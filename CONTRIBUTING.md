# Contributing to GPU Bypass for POWER & PowerPC Systems

Thank you for contributing to the OCuLink GPU Bypass project!

## Project Overview

Enable GPUs on IBM POWER8/POWER9 and PowerPC Mac systems by bypassing OpenFirmware/OPAL PCIe enumeration issues. Two approaches: internal PCIe rescan (no extra hardware) or OCuLink external GPU adapters.

## Development Setup

### Prerequisites

- IBM POWER8/POWER9 system (ppc64le) or Power Mac G5 (ppc64)
- Linux kernel 4.14+ (POWER) or 5.4+ (PowerPC Mac)
- Root/sudo access
- OCuLink adapter and cables for external GPU setup

### Environment Setup

```bash
# Clone the repository
git clone https://github.com/Scottcjn/oculink-gpu-bypass.git
cd oculink-gpu-bypass

# Review the scripts directory
ls -la scripts/

# Key scripts:
#   oculink-gpu-rescan.sh      - Main GPU rescan utility
#   pnv-php-rescan.sh          - Internal PCIe rescan (no extra hardware)
#   eeh-recovery.sh            - EEH error recovery for POWER systems
#   endian-convert.sh           - Endianness conversion utilities
#   install-nvidia-power.sh    - NVIDIA driver installation for POWER
#   oculink-powerpc-mac.sh     - PowerPC Mac (G5) setup
```

### Testing on Emulators

If you don't have physical hardware, test scripts on:

- **QEMU ppc64le** — For POWER instruction set testing
- **86Box/Pcem** — For PowerPC Mac emulation (limited PCIe emulation)
- Code review and static analysis on real hardware pull requests

## Code Style

### Shell Scripts
- Use `#!/usr/bin/env bash` or `#!/bin/sh` as appropriate
- 2-space indentation
- `set -euo pipefail` for safety in main scripts
- Provide `--help` flag for all executable scripts
- Log to stderr with timestamps: `echo "$(date): message" >&2`

### Kernel Patches
- Follow Linux kernel coding style (checkpatch.pl)
- Document WHY the patch is needed
- Target kernel 4.14+ for POWER, 5.4+ for PowerPC Mac

### Documentation
- Markdown formatting for all docs
- Hardware tables in reStructuredText or Markdown tables
- Include tested/supported hardware matrix when possible

## Submitting Changes

1. Fork the repository
2. Create a branch: `git checkout -b fix/your-fix` or `git checkout -b feat/your-feature`
3. Make changes — test on real hardware when possible
4. Submit a pull request with:
   - Clear description of the change
   - Hardware tested on (system, GPU, OS version)
   - Any kernel/module dependencies

## Testing Guidelines

### Minimum Testing

Before submitting PRs:
- [ ] Script runs without errors on test hardware
- [ ] `--help` flag works if applicable
- [ ] No shellcheck warnings (`shellcheck scripts/*.sh`)

### Power Systems
- [ ] Tested on real POWER8/POWER9 hardware
- [ ] EEH error handling works correctly
- [ ] Driver loads after rescan

### PowerPC Mac
- [ ] Tested on real Power Mac G5 hardware
- [ ] PCIe rescan works after boot
- [ ] GPU appears in `lspci` output

## Ideas for Contributions

- Additional GPU models in compatibility table
- Automated testing CI for QEMU ppc64le
- Documentation improvements
- Scripts for other GPU brands (Intel, etc.)
- macOS-side fixes for Power Mac G5

## Related Documentation

- [Endian Conversion Guide](docs/ENDIAN_CONVERSION.md)
- [NVIDIA Driver Installation](docs/NVIDIA_POWER.md)
- [OCuLink Hardware Setup](docs/HARDWARE_SETUP.md)
