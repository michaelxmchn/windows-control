# Windows PowerShell (管理员运行)

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "  Windows 远程控制设置脚本" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# 1. 安装 OpenSSH
Write-Host "1. 安装 OpenSSH..." -ForegroundColor Yellow
Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0 -ErrorAction SilentlyContinue | Out-Null
Start-Service sshd -ErrorAction SilentlyContinue | Out-Null
Set-Service -Name sshd -StartupType Automatic -ErrorAction SilentlyContinue | Out-Null
Write-Host "   OpenSSH 已安装" -ForegroundColor Green

# 2. 获取 Tailscale IP
Write-Host ""
Write-Host "2. Tailscale IP：" -ForegroundColor Yellow
if (Get-Command "tailscale" -ErrorAction SilentlyContinue) {
    tailscale ip 2>&1 | Out-Host
} else {
    Write-Host "   未安装 Tailscale，请先安装：https://tailscale.com/download" -ForegroundColor Red
}

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "完成后告诉我 Tailscale IP，我来控制！" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
