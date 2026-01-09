sudo qemu-system-x86_64 \
  -enable-kvm \
  -machine pc-q35-4.2,accel=kvm \
  -cpu Penryn,kvm=on,vendor=GenuineIntel,+invtsc,vmware-cpuid-freq=on \
  -smp 4 \
  -m 4096 \
  \
  -device isa-applesmc,osk="ourhardworkbythesewordsguardedpleasedontsteal(c)AppleComputerInc" \
  -smbios type=2 \
  \
  -drive if=pflash,format=raw,readonly=on,file=OVMF_CODE.fd \
  -drive if=pflash,format=raw,file=macOS_Montery_VARS.fd \
  \
  -device ich9-ahci,id=sata \
  -drive id=OpenCore,if=none,format=qcow2,file=OpenCore/OpenCore.qcow2 \
  -device ide-hd,bus=sata.0,drive=OpenCore,bootindex=0 \
  \
  -drive id=MacHDD,if=none,format=qcow2,file=mac_hdd_ng.img \
  -device ide-hd,bus=sata.1,drive=MacHDD,bootindex=1 \
  \
  -netdev user,id=n1,hostfwd=tcp::10022-:22,hostfwd=tcp::5901-:5900 \
  -device vmxnet3,netdev=n1,mac=52:54:00:e6:85:40 \
  \
  -device pcie-root-port,id=rp1,slot=0x1,chassis=1,multifunction=on \
  -device vfio-pci,host=03:00.0,bus=rp1,addr=0x0,multifunction=on,x-vga=on,x-no-kvm-intx=on \
  -device vfio-pci,host=03:00.1,bus=rp1,addr=0x1 \
  \
  -usb \
  -device usb-tablet \
  -device usb-kbd \
  \
  -rtc base=utc \
  -no-hpet \
  \
  -vga none \
  -display none \
  -monitor stdio
