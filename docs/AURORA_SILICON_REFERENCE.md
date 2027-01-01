# Aurora Silicon — Apple Silicon OS research reference

Reviewed: 2027-01-01 JST. **HOLD for production computers; read-only research only.** This is not a macOS setup profile and must not be called from install.sh or a Brewfile.

## Sources

- [Aurora Silicon project](https://aurorasilicon.org/), [December 22, 2026 beta announcement](https://aurorasilicon.org/blog/aurora-beta/), [live hardware matrix](https://aurorasilicon.org/devices/).
- [Hardware validation repository, pinned revision 3aac8f883b4e73afa5b821ced44dc2ce5d6d1bbc](https://github.com/aurora-silicon/hardware-validation/tree/3aac8f883b4e73afa5b821ced44dc2ce5d6d1bbc).
- [Glass Windows driver research, pinned revision bedee3ecbe092a06e1a6433d4571e11d95cb5cc2](https://github.com/aurora-silicon/Glass/tree/bedee3ecbe092a06e1a6433d4571e11d95cb5cc2).
- [User-shared article dated 2026-12-31](https://gigazine.net/news/20261231-linux-on-apple-silicon-m1-m6/).

Linux is a public beta built on Asahi Linux, with a distribution selection including Omarchy, Fedora, Arch Linux ARM, Debian, NixOS and an Ubuntu-based edition. Per-device installation availability and drivers differ. Windows ARM64 native driver work (Glass) is experimental, not equivalent to a stable supported Windows installer. Do not assume Windows x86 compatibility or accelerated AI workloads from driver bring-up. Source/project license claims are not a license assessment of bundled firmware, operating system images or third-party distributions; no code or binaries are redistributed here.

## MacBook Pro 16-inch M1 Max (j316c) — evidence

The project marks its installer tested and says boot, basic GPU/Vulkan, display, Wi-Fi and some sleep tests worked under specific builds/firmware. This is **project-reported evidence, not independent validation on another machine**. The official matrix distinguishes graphics and media test pins. Video encoding is partial; one 27.2 non-default test found second-encoder failures, HDR abnormalities and sleep wakeups ([board report #141](https://github.com/aurora-silicon/hardware-validation/issues/141)). A related encoder issue is [#6828](https://github.com/aurora-silicon/linux/issues/6828), now shown linked to #6874; pending a new matched packaged-build validation, do not assume the failure persists or is resolved on every machine. The matrix's Neural Engine result describes driver/node visibility without running actual inference on that board. Secure boot and encrypted disk unlock are not recorded there for j316c.

## Reassessment criteria

- Compare exact board identifier, firmware, supported released installer, kernel/Mesa/bootloader pins; check official security and recovery documentation and source/image licenses. Don't test on a production Mac while generation/build jobs are active.
- Verify reproducible restorable backups, recovery media and tested rollback first. Any disk repartitioning, boot policy, firmware change, OS install, or disabling security requires independent explicit authorization and a suitable spare test machine.
- Prefer ARM64 Linux VM or existing Linux/Windows lab for portability QA; VM results cannot prove device-native GPU/ANE/encoder support.
- For later authorized native research, verify stable power/thermals, sleep, Wi-Fi, external displays and I/O; benchmark creative app build/launch, Blender/graphics, FFmpeg actual encode/decode, and representative inference. A visible accelerator or Vulkan capability is not proof of ML framework compatibility or performance.
- No installation, download, partition changes or host settings changes performed. Current macOS setup profiles remain unchanged.

## 日本語

Apple Siliconに直接Linuxを動かす技術として注目。Windowsネイティブ化はまだドライバー開発段階。M1 Maxの公開実証にはGPU/Vulkanなどの成果があるが、映像エンコード・HDR・スリープ・セキュリティなど機種別の残課題がある。現行の制作環境維持を優先し、まず情報の保管のみ。別の安全な検証機や仮想環境で目的に合う範囲を確かめてから、本体への導入を別判断する。
