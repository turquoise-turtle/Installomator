jamfconnect)
    name="Jamf Connect"
    type="pkgInDmg"
    packageID="com.jamf.connect"
    downloadURL="https://files.jamfconnect.com/JamfConnect.dmg"
    appNewVersion=$(curl -fsIL "${downloadURL}" | grep "x-amz-meta-version" | grep -o "[0-9.].*[0-9.].*[0-9]")
    expectedTeamID="483DWKW443"
    printlog "WARNING for ERROR: Label jamfconnect should not be used. Since Jamf Connect 3.0 the dmg only contains JamfConnectLogin.pkg, so this label installs the login window and not the menu bar app. Use jamfconnectlogin instead. This label will be disabled in the next release." REQ
    ;;
