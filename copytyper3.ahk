#Requires AutoHotkey v2.0
#SingleInstance Force ; Prevents multiple instances from running

; Press Ctrl+Shift+V to trigger
^+v::
{
    ; Store clipboard locally to avoid slow calls during the loop
    LocalText := A_Clipboard
    
    ; SetKeyDelay(DelayBetweenKeys, PressDuration)
    ; 10ms delay is very fast, but 20ms hold time ensures the VM registers it.
    SetKeyDelay 10, 20
    
    ; SendEvent is generally more reliable for high-speed VM input
    Loop Parse, LocalText
    {
        ; {Raw} ensures symbols like # or ! don't trigger Windows/Alt shortcuts
        SendEvent "{Raw}" A_LoopField
    }
}