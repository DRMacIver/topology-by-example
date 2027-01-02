"""Time a Lean build or profile a module using the pinned Lake configuration.

Examples (from the repository root):
  python3 tools/lean_build_profile.py --cold --threads 4 --output work/lean-baseline
  python3 tools/lean_build_profile.py --cold --threads auto --output work/lean-local
  python3 tools/lean_build_profile.py --cold-table --threads 4 --output work/lean-table
  python3 tools/lean_build_profile.py --profile TopologyByExample.Theorems.Example \
      --output work/lean-example

Cold means no project build artifacts, with Mathlib already prebuilt. Existing
project artifacts are moved aside, never removed. Close other builds in this
checkout before running. Profiling compiles a module anew against built imports;
it is not a cold whole-project measurement.

--cold-table uses a temporary copy with unrelated dependencies cached.
It rechecks the finite T₀ slice and the 32-coordinate classification together.
"""

from __future__ import annotations

import argparse
from functools import cache
import hashlib
import json
import os
from pathlib import Path
import platform
import re
import resource
import shutil
import subprocess
from tempfile import TemporaryDirectory
import time
import uuid

ROOT = Path(__file__).resolve().parents[1]
TABLE = "TopologyByExample.Wip.FiniteT0Compact"
BUILT = re.compile(r"Built (TopologyByExample[\w.]*) \(([\d.]+)(ms|s)\)")


def module_times(log: str) -> dict[str, float]:
    """Elapsed module times overlap; their sum is not process CPU time."""
    return {name: float(value) / (1000 if unit == "ms" else 1)
            for name, value, unit in BUILT.findall(log)}


def input_digest(lean: Path) -> str:
    paths = [lean / name for name in ("lean-toolchain", "lake-manifest.json", "lakefile.toml",
                                     "TopologyByExample.lean")]
    snapshot = lean / "vendor/mathlib/snapshot.json"
    if snapshot.is_file():
        paths.append(snapshot)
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


def project_imports(lean: Path, name: str) -> list[str]:
    source = lean / Path(*name.split(".")).with_suffix(".lean")
    return re.findall(
        r"^\s*(?:public\s+)?(?:meta\s+)?import\s+(TopologyByExample(?:\.\w+)+)",
        source.read_text(), re.M)


def critical_path(lean: Path, durations: dict[str, float]) -> tuple[float, list[str]]:
    """Longest import chain by measured module times, in build order.

    Lake rounds elapsed times. The sum excludes scheduler gaps and includes
    any contention experienced by these jobs. Warm imports have no cost.
    """
    @cache
    def longest(name: str) -> tuple[float, list[str]]:
        previous = (longest(dep) for dep in project_imports(lean, name) if dep in durations)
        elapsed, path = max(previous, default=(0.0, []))
        return elapsed + durations[name], [*path, name]

    return longest(TABLE)


def table_inputs(lean: Path) -> tuple[set[str], set[str]]:
    """Find the table and unrelated imports. Lake verifies the split."""
    modules = set()
    pending = [TABLE]
    while pending:
        name = pending.pop()
        if name in modules:
            continue
        modules.add(name)
        pending.extend(project_imports(lean, name))
    # The public slice also contains the projected witness table and much of
    # the topology needed by the full table. Include both in the timed build.
    prefixes = ("TopologyByExample.Wip.", "TopologyByExample.Slices.FiniteT0.")
    cold = {m for m in modules if m.startswith(prefixes)}
    return cold, modules - cold


def table_changed(lean: Path, changes: list[str]) -> bool:
    """Run the cold measurement on table PRs without charging unrelated builds."""
    inputs = {"tools/lean_build_profile.py", "tools/gen_finite_t0_compact.py",
              "tools/gen_finite_t0_catalogue.py"}
    cold, _ = table_inputs(lean)
    inputs.update("lean/" + name.replace(".", "/") + ".lean" for name in cold)
    return not inputs.isdisjoint(changes)


def stage_table(lean: Path, target: Path, cold: set[str], warm: set[str]) -> None:
    """Copy sources and only warm build products into an empty Lake package."""
    (target / ".lake").mkdir()
    (target / ".lake/packages").symlink_to((lean / ".lake/packages").resolve(),
                                            target_is_directory=True)
    if (lean / "vendor/mathlib").is_dir():
        (target / "vendor").symlink_to((lean / "vendor").resolve(), target_is_directory=True)
    for file in ["lake-manifest.json", "lakefile.toml", "lean-toolchain", "TopologyByExample.lean"]:
        shutil.copyfile(lean / file, target / file)
    for name in cold | warm:
        path = Path(*name.split("."))
        source = path.with_suffix(".lean")
        (target / source.parent).mkdir(exist_ok=True, parents=True)
        shutil.copyfile(lean / source, target / source)
        if name not in warm:
            continue
        for directory in [".lake/build/lib/lean", ".lake/build/ir"]:
            parent = Path(directory) / path.parent
            (target / parent).mkdir(exist_ok=True, parents=True)
            for file in (lean / parent).glob(path.name + ".*"):
                if file.is_file() and not file.name.endswith(".setup.json"):
                    shutil.copyfile(file, target / parent / file.name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--threads", default=os.environ.get("LEAN_NUM_THREADS", "auto"))
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--cold", action="store_true")
    mode.add_argument("--cold-table", action="store_true")
    mode.add_argument("--profile", metavar="MODULE")
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    threads = thread_count(args.threads)
    lean = ROOT / "lean"
    out = args.output.resolve()
    out.mkdir(parents=True, exist_ok=True)
    if (out / "result.json").exists():
        parser.error("output already contains a measurement; choose a new directory")
    # Lake reads its local artifact cache by default when one exists (`--no-cache` covers only
    # downloads); `false` keeps a measurement cold even when LAKE_CACHE_DIR is set.
    env = dict(os.environ, LEAN_NUM_THREADS=str(threads), LAKE_ARTIFACT_CACHE="false")
    # This guard cannot compile Mathlib or discard a warm project build on failure.
    subprocess.run(["lake", "build", "--no-build", "Mathlib"], cwd=lean, env=env, check=True)
    before = input_digest(lean)
    backup = None
    cold = set()
    cwd = lean
    temp = None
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
    elif args.cold_table:
        cold, warm = table_inputs(lean)
        temp = TemporaryDirectory(prefix="table-", dir=out)
        cwd = Path(temp.name)
        stage_table(lean, cwd, cold, warm)
        subprocess.run(["lake", "build", "--no-build", *sorted(warm)],
                       cwd=cwd, env=env, check=True)
        print(f"Verified {len(warm)} cached imports; rebuilding {len(cold)} table modules")
        command = ["lake", "build", "--wfail", "--no-cache", TABLE]
    else:
        if args.cold:
            backup = prepare_cold_build(lean)
        command = ["lake", "build", "--wfail", "--no-cache"]
    model = cpu_model()
    print(f"Running with {threads} Lean threads; log: {out / 'build.log'}", flush=True)
    usage_before = resource.getrusage(resource.RUSAGE_CHILDREN)
    started = time.monotonic()
    with (out / "build.log").open("w") as log:
        process = subprocess.run(command, cwd=cwd, env=env, stdout=log, stderr=subprocess.STDOUT)
    elapsed = time.monotonic() - started
    usage_after = resource.getrusage(resource.RUSAGE_CHILDREN)
    if temp is not None:
        temp.cleanup()
    after = input_digest(lean)
    durations = module_times((out / "build.log").read_text(errors="replace"))
    mode_name = ("cold-table" if args.cold_table else "module-profile" if args.profile
                 else "cold" if args.cold else "incremental")
    result = {"mode": mode_name, "expected_cold_modules": sorted(cold),
              "threads": threads, "elapsed_seconds": elapsed, "exit_code": process.returncode,
              "user_seconds": usage_after.ru_utime - usage_before.ru_utime,
              "system_seconds": usage_after.ru_stime - usage_before.ru_stime,
              "platform": platform.platform(), "logical_cpus": os.cpu_count(), "cpu_model": model,
              "input_sha256_before": before, "input_sha256_after": after,
              "inputs_unchanged": before == after, "command": command,
              "preserved_build": str(backup) if backup else None,
              "module_elapsed_seconds": durations}
    if args.cold_table and before == after and not process.returncode and durations.keys() == cold:
        seconds, chain = critical_path(lean, durations)
        result["critical_path_seconds"] = seconds
        result["critical_path"] = chain
        print(f"Longest timed import chain spans approximately {seconds:.1f}s")
    (out / "result.json").write_text(json.dumps(result, indent=2) + "\n")
    print(f"Finished in {elapsed:.1f}s; exit {process.returncode}; {len(durations)} compiled modules")
    if before != after:
        raise SystemExit("inputs changed during measurement; do not use this benchmark")
    if args.cold_table and not process.returncode and durations.keys() != cold:
        raise SystemExit("compiled modules differ from the table dependency set; discard this run")
    raise SystemExit(process.returncode)


if __name__ == "__main__":
    main()
