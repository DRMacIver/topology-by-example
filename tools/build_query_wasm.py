"""Build the WebAssembly bundle (`tbe-query-wasm`) for the static site.

Requires:
- `rustup target add wasm32-unknown-unknown`
- `wasm-bindgen-cli` (`cargo install wasm-bindgen-cli`)

Outputs `tbe_query_wasm.js` and `tbe_query_wasm_bg.wasm` to
`src/topology_by_example/site/static/wasm/` (or `--out DIR`).
"""
from __future__ import annotations

import argparse
from pathlib import Path
import shutil
import subprocess
import sys

REPO_ROOT = Path(__file__).resolve().parent.parent
DEFAULT_OUT = REPO_ROOT / "src" / "topology_by_example" / "site" / "static" / "wasm"


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="Build tbe-query-wasm for the static site")
    ap.add_argument("--out", type=Path, default=DEFAULT_OUT, help="Output directory for WASM JS/binary")
    args = ap.parse_args(argv)

    if shutil.which("wasm-bindgen") is None:
        print(
            "Error: `wasm-bindgen` CLI not found on PATH. Install via `cargo install wasm-bindgen-cli`.",
            file=sys.stderr,
        )
        return 1

    subprocess.run(
        [
            "cargo",
            "build",
            "--manifest-path",
            str(REPO_ROOT / "rust" / "Cargo.toml"),
            "-p",
            "tbe-query-wasm",
            "--target",
            "wasm32-unknown-unknown",
            "--release",
        ],
        check=True,
    )

    wasm_bin = (
        REPO_ROOT
        / "rust"
        / "target"
        / "wasm32-unknown-unknown"
        / "release"
        / "tbe_query_wasm.wasm"
    )
    args.out.mkdir(parents=True, exist_ok=True)
    subprocess.run(
        [
            "wasm-bindgen",
            "--target",
            "web",
            "--no-typescript",
            "--out-dir",
            str(args.out),
            str(wasm_bin),
        ],
        check=True,
    )
    print(f"Built WASM query engine bundle in {args.out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
