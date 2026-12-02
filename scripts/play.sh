#/usr/bin/bash env

case "$1" in
    tdu)
        echo "Running TDU-Moded..."
         cd ~/Games/Test_Drive_Unlimited_Win_Files_EN_MODDED/Game\ Files/ && wine TestDriveUnlimited.exe 
        ;;
    tdu-n)
        echo "Running TDU-Normal..."
        cd ~/Games/Test_Drive_Unlimited_Win_Files_EN/Game\ Files/ && wine TestDriveUnlimited.exe 
        ;;
    nfsmw)
        echo "Running Need For Speed Most Wanted..."
        cd ~/.wine/drive_c/Program\ Files\ \(x86\)/NFS\ Most\ Wanted/ && wine speed.exe
        ;;
    *)
        echo "Usage: ./play {tdu|tdu-n|nfsmw}"
        exit 1
        ;;
esac
