# Contributing

Thanks for contributing to GPU bypass support for POWER and PowerPC systems.
This project touches PCIe rescans, kernel patches, driver setup, and hardware
documentation, so careful validation notes are as important as the code itself.

## Getting Started

1. Read `README.md` to understand the two supported paths: internal PCIe rescan
   and external OCuLink GPU attachment.
2. Review the relevant docs before changing behavior:
   - `docs/POWER_PCIE_COMPATIBILITY.md` for hardware and driver notes.
   - `docs/ENDIAN_CONVERSION.md` for big-endian and little-endian guidance.
   - `BCOS.md` for the project certification context.
3. Work on a focused branch:

   ```bash
   git checkout -b your-change-name
   ```

## Development Workflow

Keep pull requests scoped to one kind of change:

- `scripts/` for operational shell scripts and systemd units.
- `patches/` for kernel or driver patch work.
- `docs/` for compatibility notes, troubleshooting, and setup guidance.

Do not combine risky PCIe behavior changes with broad documentation cleanup.
Small hardware-specific changes are easier to review and safer for users to test.

## Testing and Validation

Most scripts require root and real POWER or PowerPC hardware. If you test on
hardware, include:

- System model and CPU architecture from `uname -m`.
- GPU model, driver version, and connection type.
- Commands run, such as `scripts/pnv-php-rescan.sh` or
  `scripts/oculink-gpu-rescan.sh`.
- Relevant `lspci`, `dmesg`, OPAL, or EEH output.
- Whether the GPU was detected before and after the change.

If you cannot test on hardware, say so clearly and include static validation
instead, for example:

```bash
bash -n scripts/*.sh
git apply --check patches/*.patch
```

## Script Guidelines

- Keep scripts POSIX-friendly unless a Bash feature is already required.
- Preserve root checks for scripts that write to `/sys`, load modules, or rescan
  PCIe devices.
- Log actions before changing PCIe, EEH, module, or driver state.
- Quote variables and paths.
- Prefer explicit troubleshooting output over silent failure.

## Documentation Guidelines

- Mark untested hardware as pending or unverified.
- Include architecture and endianness details when relevant.
- Prefer reproducible commands over vague setup descriptions.
- Keep safety notes close to commands that can affect PCIe state or drivers.

## Pull Request Checklist

Before opening a PR, include:

- A summary of the hardware path affected.
- Validation commands and output, or a clear note that hardware testing was not
  available.
- Any risks, rollback steps, or known limitations.
- Links to related issues, logs, or upstream driver/kernel references.

