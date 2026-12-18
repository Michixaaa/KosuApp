# Claude Code の作業終了を Windows の通知で知らせる
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$notify = New-Object System.Windows.Forms.NotifyIcon
$notify.Icon = [System.Drawing.SystemIcons]::Information
$notify.Visible = $true
$notify.ShowBalloonTip(5000, "Claude Code", "Claude Codeがタスクを終了しました", [System.Windows.Forms.ToolTipIcon]::Info)

# 通知が表示されるまで待ってから後片付けする
Start-Sleep -Seconds 5
$notify.Dispose()
