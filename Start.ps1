#requires -Version 5.1
param([string]$GameDir, [switch]$PrepareOnly)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$patch = Join-Path $PSScriptRoot 'patch'
$play = Join-Path $PSScriptRoot 'game'
$saves = Join-Path $PSScriptRoot 'saves'
$shared = Join-Path $PSScriptRoot 'shared'
$checks = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'checksums.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$files = 'Primordia.ags','Primordia.exe','SDL2.dll','ENGV.tmp','speech.vox','audio.vox','Fallen.pdf'
$fonts = @{0=0; 1=1; 2=1; 3=0; 4=0; 5=0; 7=0; 8=0; 9=9}

function Confirm-GameFile([string]$File, [string]$Expected) {
    if (-not (Test-Path -LiteralPath $File -PathType Leaf)) { throw "找不到文件 $File" }
    if ((Get-FileHash -LiteralPath $File -Algorithm SHA256).Hash -ne $Expected) {
        throw "文件校验失败 $File。请确认 Steam Windows 版为 Build 27697428，且补丁已完整解压。"
    }
}

function Write-BookOverlay([string]$Folder) {
    # Steam build 27697428 embeds a 226574621-byte sprite bank at this offset.
    # Each delta entry changes one palette index in a book page.
    $archive = [IO.File]::OpenRead((Join-Path $Folder 'Primordia.ags'))
    try {
        $archive.Position = 618330163
        $reader = [IO.BinaryReader]::new($archive)
        $bank = $reader.ReadBytes(226574621)
        if ($bank.Length -ne 226574621) { throw '图像资源不完整。' }
    } finally { $archive.Dispose() }

    $delta = [IO.BinaryReader]::new([IO.File]::OpenRead((Join-Path $patch 'book.delta')))
    try {
        while ($delta.BaseStream.Position -lt $delta.BaseStream.Length) {
            $index = $delta.ReadUInt32()
            $bank[$index] = $delta.ReadByte()
        }
    } finally { $delta.Dispose() }
    $output = Join-Path $Folder 'acsprset.spr'
    [IO.File]::WriteAllBytes($output, $bank)
    Confirm-GameFile $output $checks.sprites
}

function New-ChineseGame([string]$Source) {
    if ([string]::IsNullOrWhiteSpace($Source)) {
        Write-Host '在 Steam 库中右击 Primordia，选择「管理」→「浏览本地文件」。'
        $Source = Read-Host '复制游戏文件夹的完整路径，粘贴到这里后按回车'
    }
    if ([string]::IsNullOrWhiteSpace($Source)) { throw '未指定原版游戏目录。' }
    $Source = (Get-Item -LiteralPath $Source.Trim().Trim('"')).FullName
    if ([IO.File]::Exists($Source)) { $Source = [IO.Path]::GetDirectoryName($Source) }
    Write-Host '正在核对原版文件与汉化补丁……'
    foreach ($name in $files) { Confirm-GameFile (Join-Path $Source $name) $checks.original.$name }
    foreach ($name in 'SChinese.tra','acsetup.cfg','book.delta','agsfnt0.ttf','agsfnt1.ttf','agsfnt9.ttf') {
        Confirm-GameFile (Join-Path $patch $name) $checks.patch.$name
    }

    Write-Host '正在创建独立副本并生成中文书页，首次启动需要一点时间……'
    $temp = Join-Path $PSScriptRoot ('.prepare-' + [guid]::NewGuid().ToString('N'))
    [void][IO.Directory]::CreateDirectory($temp)
    foreach ($name in $files) {
        [IO.File]::Copy((Join-Path $Source $name), (Join-Path $temp $name))
    }
    foreach ($slot in $fonts.Keys) {
        $font = 'agsfnt' + $fonts[$slot] + '.ttf'
        [IO.File]::Copy((Join-Path $patch $font), (Join-Path $temp "agsfnt$slot.ttf"))
    }
    [IO.File]::Copy((Join-Path $patch 'SChinese.tra'), (Join-Path $temp 'SChinese.tra'))
    [IO.File]::Copy((Join-Path $patch 'acsetup.cfg'), (Join-Path $temp 'acsetup.cfg'))
    Write-BookOverlay $temp
    [IO.File]::WriteAllText((Join-Path $temp '.primordia-zh-cn'), 'v1.0.1')
    if ([IO.Path]::GetDirectoryName($temp) -ne $PSScriptRoot -or
        [IO.Path]::GetDirectoryName($play) -ne $PSScriptRoot -or
        (Get-Item -LiteralPath $temp -Force).Attributes.HasFlag([IO.FileAttributes]::ReparsePoint)) {
        throw '临时目录异常，已停止安装。'
    }
    [IO.Directory]::Move($temp, $play)
}

try {
    if (-not (Test-Path -LiteralPath $play)) { New-ChineseGame $GameDir }
    $marker = Join-Path $play '.primordia-zh-cn'
    if (-not [IO.File]::Exists($marker) -or [IO.File]::ReadAllText($marker).Trim() -notin @('v1.0.0','v1.0.1')) {
        throw '此处已存在其他 game 目录。请将补丁解压到新的空文件夹中。'
    }
    Write-Host '正在检查中文副本的程序、资源、语音、书页和字库……'
    try {
        foreach ($name in $files) {
            Confirm-GameFile (Join-Path $play $name) $checks.original.$name
        }
        Confirm-GameFile (Join-Path $play 'SChinese.tra') $checks.patch.'SChinese.tra'
        Confirm-GameFile (Join-Path $play 'acsprset.spr') $checks.sprites
        foreach ($slot in $fonts.Keys) {
            $font = 'agsfnt' + $fonts[$slot] + '.ttf'
            Confirm-GameFile (Join-Path $play "agsfnt$slot.ttf") $checks.patch.$font
        }
        # User settings can change independently of the distributed configuration.
        if (-not [IO.File]::Exists((Join-Path $play 'acsetup.cfg'))) { throw '缺少 acsetup.cfg。' }
    } catch {
        throw ("中文副本不完整。请备份 saves 和 shared，把补丁目录里的 game 改为未使用的名字，再双击 Start.cmd 生成副本。{0}" -f $_.Exception.Message)
    }
    [void][IO.Directory]::CreateDirectory($saves)
    [void][IO.Directory]::CreateDirectory($shared)
    if ($PrepareOnly) { Write-Host '中文副本已准备好。'; exit 0 }
    Write-Host '标题画面请保留 ENGLISH，直接点击 START GAME。'
    Push-Location -LiteralPath $play
    try {
        & '.\Primordia.exe' --localuserconf --user-data-dir $saves --shared-data-dir $shared --windowed --gfxdriver software --gfxfilter stdscale 3 --translation SChinese (Join-Path $play 'Primordia.ags') | Out-Null
        $code = $LASTEXITCODE
    } finally { Pop-Location }
    exit $code
} catch {
    Write-Host $_.Exception.Message -ForegroundColor Red
    exit 1
}
