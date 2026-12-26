# Fairchild Channel F for KriSTer (AMD Kria KV260)

KV260 port of **Fairchild Channel F** (`channelf`) built on the [`KriSTer-devel`](https://github.com/KriSTer-devel) FPGA framework.

## Verification Status

- **Category:** Console
- **Status:** **XSIM PASS (HS=564 VS=2 DE=507 RGB=52513) + VIVADO QUEUED (pending morning KV260 HDMI test)**
- **Port Notes:** Fixed 3.58MHz MMCM+div8 PLL (+0.033%), fixed emu trailing comma & ADC_BUS inout.
- **Live HDMI Test:** Pending morning KV260 hardware validation with real game ROMs *(no ROMs or BIOS files are included in this repository)*

## Upstream Attribution

- **Upstream MiSTer Core:** [https://github.com/MiSTer-devel/ChannelF_MiSTer](https://github.com/MiSTer-devel/ChannelF_MiSTer)
- **Upstream Commit:** `173e094ccc18`

## Repository Layout

- `rtl/` — KV260-ported HDL sources (`pll.sv`, `emu_patched.sv`, `kv260_core_emu_adapter.sv`, and Vivado-patched upstream RTL)
- `kv260/` — Portable Vivado 2024.1 build Tcl (`build_channelf_kv260.tcl`), drop-in core manifest (`channelf.kvcore`), and `manifest.json`

## Building

```bash
git clone https://github.com/KriSTer-devel/Template_KriSTer.git
git clone https://github.com/KriSTer-devel/ChannelF_KriSTer.git
git clone https://github.com/MiSTer-devel/ChannelF_MiSTer.git ChannelF_KriSTer/upstream && git -C ChannelF_KriSTer/upstream checkout 173e094ccc18
export KRISTER_TEMPLATE_DIR="$(pwd)/Template_KriSTer"
export UPSTREAM_CORE_DIR="$(pwd)/ChannelF_KriSTer/upstream"
vivado -mode batch -stack 2000 -source ChannelF_KriSTer/kv260/build_channelf_kv260.tcl -tclargs --jobs 4
```

## License & Media Policy

This repository contains **source code only**. Zero copyrighted ROMs, BIOSes, bitstreams, or screenshots are distributed here.
