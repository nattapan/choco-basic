# 1. Prioritize H.264/AVC 444 graphics mode (Required)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v AVC444ModePreferred /t REG_DWORD /d 1 /f

# 2. Enable H.264/AVC hardware encoding via GPU (Optional, recommended if host has a modern GPU)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v AVCHardwareEncodePreferred /t REG_DWORD /d 1 /f

# 3. Use hardware graphics adapters for RDP sessions (Optional, helps discrete GPUs)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v bEnumerateHWBeforeSW /t REG_DWORD /d 1 /f

# 4. Apply policy changes
gpupdate /force
