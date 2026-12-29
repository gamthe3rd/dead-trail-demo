Unicode true
!include MUI2.nsh
!include FileFunc.nsh
!define N "Dead Trail Demo"
!define K "Software\Microsoft\Windows\CurrentVersion\Uninstall\DeadTrailDemo"
Name "${N}"
OutFile "${OUT}"
InstallDir "$LOCALAPPDATA\Programs\${N}"
InstallDirRegKey HKCU "Software\GAM3 Studios\${N}" "Folder"
RequestExecutionLevel user
SetCompressor zlib
BrandingText "GAM3 Studios"
VIProductVersion "0.29.0.0"
VIAddVersionKey "ProductName" "${N}"
VIAddVersionKey "CompanyName" "GAM3 Studios"
VIAddVersionKey "FileDescription" "${N} Setup"
VIAddVersionKey "FileVersion" "0.29.0.0"
VIAddVersionKey "LegalCopyright" "GAM3 Studios"
!define MUI_ICON "${HERE}\inside\icon.ico"
!define MUI_UNICON "${HERE}\inside\icon.ico"
!define MUI_ABORTWARNING
!define MUI_FINISHPAGE_RUN "$INSTDIR\${N}.exe"
!define MUI_FINISHPAGE_RUN_TEXT "Play now"
!define MUI_FINISHPAGE_TITLE "Ready to play"
!define MUI_FINISHPAGE_TEXT "Dead Trail Demo is installed. The icon is on your desktop.$\r$\n$\r$\nThe first start takes the longest. After that it is much faster."
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"
Section
  SetOutPath "$INSTDIR"
  File /r "${FILES}\*.*"
  CreateShortCut "$DESKTOP\${N}.lnk" "$INSTDIR\${N}.exe"
  CreateShortCut "$SMPROGRAMS\${N}.lnk" "$INSTDIR\${N}.exe"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  WriteRegStr HKCU "Software\GAM3 Studios\${N}" "Folder" "$INSTDIR"
  WriteRegStr HKCU "${K}" "DisplayName" "${N}"
  WriteRegStr HKCU "${K}" "Publisher" "GAM3 Studios"
  WriteRegStr HKCU "${K}" "DisplayVersion" "0.29"
  WriteRegStr HKCU "${K}" "DisplayIcon" "$INSTDIR\${N}.exe"
  WriteRegStr HKCU "${K}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegDWORD HKCU "${K}" "NoModify" 1
  WriteRegDWORD HKCU "${K}" "NoRepair" 1
  ${GetSize} "$INSTDIR" "/S=0K" $0 $1 $2
  IntFmt $0 "0x%08X" $0
  WriteRegDWORD HKCU "${K}" "EstimatedSize" "$0"
SectionEnd
; takes away only what was installed: files somebody else put in the folder stay, and so do the saves
Section "Uninstall"
  !include "${LIST}"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
  Delete "$DESKTOP\${N}.lnk"
  Delete "$SMPROGRAMS\${N}.lnk"
  DeleteRegKey HKCU "${K}"
  DeleteRegKey HKCU "Software\GAM3 Studios\${N}"
SectionEnd