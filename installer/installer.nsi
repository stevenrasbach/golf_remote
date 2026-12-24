; Pureplay Golf Remote installer. Build it with build.bat (needs NSIS 3).
Unicode true
ManifestDPIAware true
!include MUI2.nsh
!include FileFunc.nsh
!include LogicLib.nsh
!define TITLE "Pureplay Golf Remote"    ; the name shown on screen
!define APP "Golf Remote"             ; file, folder and shortcut names
!define VERSION "1.1.1"
!define UNINST "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP}"

Name "${TITLE}"
OutFile "..\dist\Golf-Remote-Setup.exe"
RequestExecutionLevel user            ; installs for this user, no admin needed
InstallDir "$LOCALAPPDATA\Programs\${APP}"
SetCompressor /SOLID lzma
BrandingText "${TITLE} ${VERSION}"
VIProductVersion "${VERSION}.0"
VIAddVersionKey "ProductName" "${TITLE}"
VIAddVersionKey "FileDescription" "${TITLE} Setup"
VIAddVersionKey "FileVersion" "${VERSION}"
VIAddVersionKey "ProductVersion" "${VERSION}"
VIAddVersionKey "LegalCopyright" ""

!define MUI_ICON "golf_remote.ico"
!define MUI_UNICON "golf_remote.ico"
!define MUI_WELCOMEFINISHPAGE_BITMAP "side.bmp"
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_RIGHT
!define MUI_HEADERIMAGE_BITMAP "header.bmp"
!define MUI_HEADERIMAGE_UNBITMAP "header.bmp"
!define MUI_WELCOMEPAGE_TITLE "Welcome to ${TITLE}"
!define MUI_WELCOMEPAGE_TEXT "Control PurePlay from your phone: mulligan, aim, club, flyover and more.$\r$\n$\r$\nInstall this on the PC that runs PurePlay. Your phone doesn't need an app, just the same Wi-Fi.$\r$\n$\r$\nClick Install to continue."
!define MUI_FINISHPAGE_TITLE "${TITLE} is ready"
!define MUI_FINISHPAGE_TEXT "When it opens, scan the QR code with your phone.$\r$\n$\r$\nIf Windows Firewall asks, allow private networks so your phone can connect."
!define MUI_FINISHPAGE_RUN "$INSTDIR\${APP}.exe"
!define MUI_FINISHPAGE_RUN_TEXT "Open ${TITLE} now"
!define MUI_FINISHPAGE_SHOWREADME ""
!define MUI_FINISHPAGE_SHOWREADME_TEXT "Add a desktop shortcut"
!define MUI_FINISHPAGE_SHOWREADME_FUNCTION DesktopShortcut

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"

Function DesktopShortcut
  CreateShortcut "$DESKTOP\${APP}.lnk" "$INSTDIR\${APP}.exe"
FunctionEnd

!macro StopApp
  IfFileExists "$INSTDIR\${APP}.exe" 0 +3
    DetailPrint "Closing ${TITLE} if it is running..."
    ExecWait '"$INSTDIR\${APP}.exe" --quit'
!macroend

Section
  !insertmacro StopApp
  ; Wait for the old copy to finish closing, so its files can be replaced.
  StrCpy $1 0
  ${DoWhile} ${FileExists} "$INSTDIR\${APP}.exe"
    Delete "$INSTDIR\${APP}.exe"
    IntOp $1 $1 + 1
    ${If} $1 > 60
      MessageBox MB_ICONEXCLAMATION "${TITLE} is still running. Stop it, then run this setup again." /SD IDOK
      Abort
    ${EndIf}
    Sleep 250
  ${Loop}
  RMDir /r "$INSTDIR\_internal"
  SetOutPath "$INSTDIR"
  File /r "..\dist\${APP}\*.*"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$SMPROGRAMS\${APP}.lnk" "$INSTDIR\${APP}.exe"
  WriteRegStr HKCU "${UNINST}" "DisplayName" "${TITLE}"
  WriteRegStr HKCU "${UNINST}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${UNINST}" "DisplayIcon" "$INSTDIR\${APP}.exe"
  WriteRegStr HKCU "${UNINST}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${UNINST}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegStr HKCU "${UNINST}" "QuietUninstallString" '"$INSTDIR\Uninstall.exe" /S'
  WriteRegDWORD HKCU "${UNINST}" "NoModify" 1
  WriteRegDWORD HKCU "${UNINST}" "NoRepair" 1
  SectionGetSize 0 $0
  WriteRegDWORD HKCU "${UNINST}" "EstimatedSize" $0
SectionEnd

; "Update now" in the app runs this setup with /S /REOPEN.
Function .onInstSuccess
  ${GetParameters} $0
  ClearErrors
  ${GetOptions} $0 "/REOPEN" $1
  ${IfNot} ${Errors}
    Exec '"$INSTDIR\${APP}.exe" --no-browser'
  ${EndIf}
FunctionEnd

Section Uninstall
  !insertmacro StopApp
  Sleep 500
  RMDir /r "$INSTDIR\_internal"
  Delete "$INSTDIR\${APP}.exe"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
  Delete "$SMPROGRAMS\${APP}.lnk"
  Delete "$DESKTOP\${APP}.lnk"
  Delete "$LOCALAPPDATA\${APP}\key.txt"   ; the saved phone link
  RMDir /r "$LOCALAPPDATA\${APP}\update"
  RMDir "$LOCALAPPDATA\${APP}"
  DeleteRegKey HKCU "${UNINST}"
SectionEnd
