# TLP Power Management with Force Boost Scripts

## Repository Contents

This repository contains a complete TLP power management setup for dual GPU systems with temporary performance boost capability.

### Files Included

#### Main Configuration
- `tlp.conf` - Optimized TLP configuration for dual GPU systems
- `optimized_tlp.conf` - Alternative optimized configuration

#### Scripts
- `force-boost.sh` - Activate temporary performance boost
- `force-boost-off.sh` - Deactivate performance boost
- `force-boost-status.sh` - Check boost status

#### Documentation
- `README.md` - Complete setup documentation
- `INSTALL.md` - Installation and usage instructions
- `force_boost_documentation.md` - Detailed script documentation
- `tlp_configuration_summary.md` - TLP configuration details
- `complete_setup_summary.md` - Setup summary

#### Verification Scripts
- `verify_tlp_config.sh` - Basic TLP verification
- `verify_nvidia_tlp_config.sh` - NVIDIA-specific verification

#### Legal
- `LICENSE` - MIT License

## Installation Instructions

See `INSTALL.md` for complete installation and usage instructions.

## System Requirements

- Linux system with TLP installed
- NVIDIA proprietary drivers (if using NVIDIA GPU)
- Administrative privileges (sudo access)

## Features

- **Optimized TLP configuration** for dual GPU systems (AMD + NVIDIA)
- **Automatic power profile switching** between AC and battery
- **PRIME-compatible NVIDIA support** (driver not denylisted)
- **Temporary performance boost** via `force-boost` script
- **Battery safety threshold** (won't boost below 15%)
- **Complete configuration restoration** when boost disabled

## Author

Vikas

## License

MIT License - See LICENSE file for details.

