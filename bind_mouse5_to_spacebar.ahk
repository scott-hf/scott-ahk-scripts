#Requires AutoHotkey v2.0+

; --- State variable ---
toggle := true   ; Start enabled

TrayTip "Mouse5 Bind", "Shift+F2 To Toggle This Script ", 1

; --- Toggle binding with Shift+F2 ---
+F2:: {
    global toggle
    toggle := !toggle
    if toggle {
        TrayTip "Mouse5 Bind", "Enabled", 1
    } else {
        TrayTip "Mouse5 Bind", "Disabled", 1
    }
}

; --- Mouse5 -> Space (only when toggle is on) ---
XButton2:: {
    global toggle
    if toggle {
        Send "{Space}"
    }
}
