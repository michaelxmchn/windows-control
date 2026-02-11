# Windows 远程控制方案

## 目标

从 Linux 远程控制 Windows 系统

## 架构

```
Tailscale VPN
    │
    ├── Linux (192.168.1.17) ← 我在这里
    │       │
    │       └── SSH → Windows
    │
    └── Windows ← 你需要设置
```

## 🚀 快速开始

### 1. Windows 设置（你运行）

```powershell
# PowerShell (管理员)

# 安装 OpenSSH
Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0
Start-Service sshd
Set-Service -Name sshd -StartupType Automatic

# 安装 Tailscale
# 下载：https://tailscale.com/download
# 登录（与 Linux 相同账号）

# 获取 IP
tailscale ip
```

或者直接运行我创建的脚本：

```powershell
# 复制 setup-windows.ps1 到 Windows
# PowerShell 管理员运行
Set-ExecutionPolicy RemoteSigned -Scope Process -Force
.\setup-windows.ps1
```

### 2. 告诉我信息

设置完成后，告诉我：
1. Windows 用户名：`michael`
2. Tailscale IP：`100.x.x.x`

### 3. 我连接

```bash
./connect.sh 100.x.x.x
```

## 📁 文件

```
windows-control/
├── README.md              # 本说明
├── scripts/
│   ├── setup-windows.ps1  # Windows 设置脚本
│   └── connect.sh         # Linux 连接脚本
```

## 🔧 控制能力

| 功能 | 命令 |
|------|------|
| 执行命令 | `ssh michael@100.x.x.x "命令"` |
| 查看进程 | `tasklist` |
| 创建用户 | `net user` |
| 文件传输 | `scp` |
| 关机 | `shutdown /s /t 0` |

## 📡 GitHub

https://github.com/michaelxmchn/windows-control
