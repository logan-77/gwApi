Func CheckDisconnected()
    If Core_GetStatusError() Then Return True
    If Not Core_IsIngame() Then Return True
    If GetInstanceType() <> 2 And GetAgentExists(-2) Then Return False
    Return True
EndFunc ;==>CheckDisconnected

Func GetArrayFirstElement($aArray)
    If Not IsArray($aArray) Then _
        Exit MsgBox(16, "Error", "GetArrayFirstElement(): Parameter is not an array")

    If UBound($aArray) = 0 Then _
        Exit MsgBox(16, "Error", "GetArrayFirstElement(): Empty array")

    Return $aArray[0]
EndFunc ;==>GetArrayFirstElement

Func EnsureArray(ByRef $vValue)
    If Not IsArray($vValue) Then
        Local $aTmp[1] = [$vValue]
        $vValue = $aTmp
    EndIf

    Return UBound($vValue)
EndFunc ;==>EnsureArray

Func IsChecked($hCbx)
    Return GUICtrlRead($hCbx) = $GUI_CHECKED
EndFunc ;==>IsChecked

Func IsUnchecked($hCbx)
    Return GUICtrlRead($hCbx) = $GUI_UNCHECKED
EndFunc ;==>IsUnchecked

Func SetCtrlData($hCtrl, $sData)
    If $hCtrl > 0 Then GUICtrlSetData($hCtrl, $sData)
EndFunc ;==>SetCtrlData

; Converts an input in seconds to an HH:MM:SS string
Func GetTimeString($vSeconds)
    $vSeconds = Int($vSeconds)
    If $vSeconds < 0 Then $vSeconds = 0
    
    Local $iTotalMinutes = Floor($vSeconds / 60)
    Local $iHours = Floor($iTotalMinutes / 60)
    Local $iMinutes = Mod($iTotalMinutes, 60)
    Local $iSeconds = Mod($vSeconds, 60)

    Return StringFormat("%02d:%02d:%02d", $iHours, $iMinutes, $iSeconds)
EndFunc ;==> GetTimeString

;~ Description: Sleep a period of time, plus ping.
Func PingSleep($iMsExtra = 0, $iPing = Other_GetPing())
    Sleep($iPing + $iMsExtra)
EndFunc ;==>PingSleep
