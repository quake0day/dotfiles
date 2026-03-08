#Requires AutoHotkey v2.0

GetCurrentMonitor() {
    WinGetPos(&winX, &winY, &winW, &winH, "A")
    centerX := winX + winW // 2
    centerY := winY + winH // 2
    count := MonitorGetCount()
    Loop count {
        MonitorGetWorkArea(A_Index, &mL, &mT, &mR, &mB)
        if (centerX >= mL && centerX < mR && centerY >= mT && centerY < mB)
            return A_Index
    }
    return MonitorGetPrimary()
}

; Alt+1: Snap to left half
!1:: {
    WinRestore("A")
    mon := GetCurrentMonitor()
    MonitorGetWorkArea(mon, &L, &T, &R, &B)
    W := R - L
    H := B - T
    WinMove(L, T, W // 2, H, "A")
}

; Alt+2: Snap to right half
!2:: {
    WinRestore("A")
    mon := GetCurrentMonitor()
    MonitorGetWorkArea(mon, &L, &T, &R, &B)
    W := R - L
    H := B - T
    WinMove(L + W // 2, T, W // 2, H, "A")
}

; Alt+M: Maximize
!m:: {
    WinMaximize("A")
}

; Alt+Enter: Launch Windows Terminal
!Enter:: {
    Run("wt.exe")
}

; Alt+W: Close active window
!w:: {
    WinClose("A")
}
