; Let phones on the home Wi-Fi reach the Driftshare hub (TCP 47820, UDP discovery).
; Windows' own "allow access" prompt often only covers Public networks, which
; leaves Private home Wi-Fi blocked, so the installer adds the rule itself.

!macro customInstall
  nsExec::Exec 'netsh advfirewall firewall delete rule name="Driftshare (LAN)"'
  nsExec::Exec 'netsh advfirewall firewall add rule name="Driftshare (LAN)" dir=in action=allow program="$INSTDIR\${APP_EXECUTABLE_FILENAME}" enable=yes profile=private,domain'
!macroend

!macro customUnInstall
  nsExec::Exec 'netsh advfirewall firewall delete rule name="Driftshare (LAN)"'
!macroend
