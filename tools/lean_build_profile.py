"""Time a Lean build or profile a module using the pinned Lake configuration.

Examples (from the repository root):
  python3 tools/lean_build_profile.py --cold --threads 4 --output work/lean-baseline
  python3 tools/lean_build_profile.py --cold --threads auto --output work/lean-local
  python3 tools/lean_build_profile.py --profile TopologyByExample.Theorems.Example \
      --output work/lean-example

Cold means no project build artifacts, with Mathlib already prebuilt. Existing
project artifacts are moved aside, never removed. Close other builds in this
checkout before running. Profiling compiles a module anew against built imports;
it is not a cold whole-project measurement.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
from pathlib import Path
import platform
import re
import resource
import subprocess
import time
import uuid

ROOT = Path(__file__).resolve().parents[1]
BUILT = re.compile(r"Built (TopologyByExample[\w.]*) \(([\d.]+)(ms|s)\)")


def module_times(log: str) -> dict[str, float]:
    """Elapsed module times overlap; their sum is not process CPU time."""
    return {name: float(value) / (1000 if unit == "ms" else 1)
            for name, value, unit in BUILT.findall(log)}


def input_digest(lean: Path) -> str:
    paths = [lean / name for name in ("lean-toolchain", "lake-manifest.json", "lakefile.toml",
                                     "TopologyByExample.lean")]
    paths += sorted((lean / "TopologyByExample").rglob("*.lean"))
    digest = hashlib.sha256()
    for path in paths:
        digest.update(path.relative_to(lean).as_posix().encode() + b"\0")
        digest.update(path.read_bytes())
        digest.update(b"\0")
    return digest.hexdigest()


def thread_count(value: str) -> int:
    count = (os.cpu_count() or 1) if value == "auto" else int(value)
    if count < 1:
        raise ValueError("threads must be positive or 'auto'")
    return count


def cpu_model(*, cpuinfo: Path = Path("/proc/cpuinfo")) -> str | None:
    """Record hardware without making an unavailable metadata probe fail a build."""
    try:
        if platform.system() == "Linux":
            for line in cpuinfo.read_text(errors="replace").splitlines():
                key, _, value = line.partition(":")
                if key.strip() == "model name" and value.strip():
                    return value.strip()
        elif platform.system() == "Darwin":
            value = subprocess.run(
                ["sysctl", "-n", "machdep.cpu.brand_string"], capture_output=True,
                text=True, check=True, timeout=5,
            ).stdout.strip()
            if value:
                return value
    except (OSError, subprocess.SubprocessError):
        pass
    return None


def prepare_cold_build(lean: Path) -> Path | None:
    build = lean / ".lake/build"
    if build.is_symlink():
        raise ValueError("refusing to move a shared/symlinked build directory")
    if not build.exists():
        return None
    backup = lean / ".lake" / ("build-before-profile-" + uuid.uuid4().hex[:12])
    build.rename(backup)
    return backup


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--threads", default=os.environ.get("LEAN_NUM_THREADS", "auto"))
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--cold", action="store_true")
    mode.add_argument("--profile", metavar="MODULE")
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    threads = thread_count(args.threads)
    lean = ROOT / "lean"
    out = args.output.resolve()
    out.mkdir(parents=True, exist_ok=True)
    if (out / "result.json").exists():
        parser.error("output already contains a measurement; choose a new directory")
    env = dict(os.environ, LEAN_NUM_THREADS=str(threads))
    # This guard cannot compile Mathlib or discard a warm project build on failure.
    subprocess.run(["lake", "build", "--no-build", "Mathlib"], cwd=lean, env=env, check=True)
    before = input_digest(lean)
    backup = None
    if args.profile:
        if not re.fullmatch(r"TopologyByExample(?:\.[A-Za-z][A-Za-z0-9_]*)+", args.profile):
            parser.error("profile expects a TopologyByExample module")
        path = Path(*args.profile.split("."))
        # Lake supplies both leanOptions and build-only moreLeanArgs. --no-build
        # prevents profiling from silently compiling any missing dependencies.
        command = ["lake", "--no-build", "lean", str(path.with_suffix(".lean")),
                   "--", "--error=warning", "--profile",
                   "-Dtrace.profiler=true", "-Dtrace.profiler.threshold=20",
                   "-o", str(out / (path.name + ".olean"))]
    else:
        if args.cold:
            backup = prepare_cold_build(lean)
        command = ["lake", "build", "--wfail", "--no-cache"]
    model = cpu_model()
    print(f"Running with {threads} Lean threads; log: {out / 'build.log'}", flush=True)
    usage_before = resource.getrusage(resource.RUSAGE_CHILDREN)
    started = time.monotonic()
    with (out / "build.log").open("w") as log:
        process = subprocess.run(command, cwd=lean, env=env, stdout=log, stderr=subprocess.STDOUT)
    elapsed = time.monotonic() - started
    usage_after = resource.getrusage(resource.RUSAGE_CHILDREN)
    after = input_digest(lean)
    durations = module_times((out / "build.log").read_text())
    result = {"mode": "module-profile" if args.profile else "cold" if args.cold else "incremental",
              "threads": threads, "elapsed_seconds": elapsed, "exit_code": process.returncode,
              "user_seconds": usage_after.ru_utime - usage_before.ru_utime,
              "system_seconds": usage_after.ru_stime - usage_before.ru_stime,
              "platform": platform.platform(), "logical_cpus": os.cpu_count(), "cpu_model": model,
              "input_sha256_before": before, "input_sha256_after": after,
              "inputs_unchanged": before == after, "command": command,
              "preserved_build": str(backup) if backup else None,
              "module_elapsed_seconds": durations}
    (out / "result.json").write_text(json.dumps(result, indent=2) + "\n")
    print(f"Finished in {elapsed:.1f}s; exit {process.returncode}; {len(durations)} compiled modules")
    if before != after:
        raise SystemExit("inputs changed during measurement; do not use this benchmark")
    raise SystemExit(process.returncode)


if __name__ == "__main__":
    main()
