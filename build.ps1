$ErrorActionPreference = 'Stop'
$fx = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319'
$csc = Join-Path $fx 'csc.exe'
if (!(Test-Path $csc)) { throw 'Компилятор .NET Framework 4.x не найден.' }
$wpf = Join-Path $fx 'WPF'
& $csc /nologo /target:winexe /optimize+ /out:CozyVideo.scr /reference:System.Windows.Forms.dll /reference:System.Drawing.dll /reference:"$wpf\PresentationFramework.dll" /reference:"$wpf\PresentationCore.dll" /reference:"$wpf\WindowsBase.dll" /reference:System.Xaml.dll VideoSaver.cs
if ($LASTEXITCODE -ne 0) { throw 'Сборка не удалась.' }
Write-Host 'Готово: CozyVideo.scr'
