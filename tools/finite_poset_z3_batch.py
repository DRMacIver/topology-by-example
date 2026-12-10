# /// script
# requires-python = ">=3.12"
# dependencies = ["z3-solver>=4.13"]
# ///
"""Try a list of finite-space gaps at several sizes with a hard timeout per trial."""

from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
from hashlib import sha256
import json
from math import isfinite
from pathlib import Path
import subprocess
import sys
from tempfile import NamedTemporaryFile
from time import monotonic

from finite_poset_z3 import SOLVERS, parse_assignment


SEARCH = Path(__file__).with_name("finite_poset_z3.py")


def load_targets(path: Path) -> list[list[str]]:
    """Read projected gaps or the minimal frontier of a search report."""
    document = json.loads(path.read_text())
    if isinstance(document, dict):
        document = document.get("minimal_unwitnessed_assignments", document.get("minimal_frontier"))
    if not isinstance(document, list):
        raise ValueError("expected a list of assignments or a frontier report")
    targets = []
    seen = set()
    for item in document:
        literals = item.get("literals") if isinstance(item, dict) else item
        if not isinstance(literals, list) or not literals or not all(isinstance(l, str) for l in literals):
            raise ValueError("each target must contain a nonempty list of signed properties")
        assignment = parse_assignment(literals)
        key = frozenset(assignment.items())
        if key not in seen:
            seen.add(key)
            targets.append([p if v else "~" + p for p, v in assignment.items()])
    if not targets:
        raise ValueError("the input contains no assignments")
    return targets


def attempt(literals: list[str], size: int, settings: dict, *, script: Path = SEARCH) -> dict:
    """Run a single size in a subprocess that the parent can kill and reap."""
    timeout = settings["timeout_seconds"]
    command = [
        sys.executable, str(script), "--points", str(size), "--require", ",".join(literals),
        "--model-limit", str(settings["model_limit"]), "--random-seed", str(settings["random_seed"]),
        # Leave a small part of the outer budget for process startup and JSON output.
        "--timeout-ms", str(max(1, int(1000 * min(timeout * 0.9, timeout - 0.25)))),
    ]
    if settings["height"] is not None:
        command.extend(("--height", str(settings["height"])))
    if settings["known"] is not None:
        command.extend(("--known", settings["known"]["path"]))
    if "solver" in settings:
        command.extend(("--solver", settings["solver"]))

    start = monotonic()
    result = {"n": size}
    try:
        process = subprocess.run(command, capture_output=True, text=True, timeout=timeout)
        if process.returncode:
            result.update(status="worker-error", detail=process.stderr.strip()[-2000:],
                          returncode=process.returncode)
        else:
            payload = json.loads(process.stdout)
            run, = payload["runs"]
            complete = payload["witnesses"]
            partial = payload["partial_witnesses"]
            result.update(**run, witnesses=complete, partial_witnesses=partial)
            if complete or partial:
                result.update(status="witnessed", search_status=run["status"])
    except subprocess.TimeoutExpired:
        result.update(status="hard-timeout")
    except (OSError, ValueError, KeyError, TypeError) as error:
        result.update(status="worker-error", detail=str(error))
    result["wall_seconds"] = round(monotonic() - start, 3)
    return result


def save_report(path: Path, report: dict) -> None:
    """Write a checkpoint without exposing a partially written JSON file."""
    path.parent.mkdir(parents=True, exist_ok=True)
    with NamedTemporaryFile(mode="w", encoding="utf-8", dir=path.parent, delete=False) as tmp:
        name = Path(tmp.name)
        try:
            json.dump(report, tmp, indent=2)
            tmp.write("\n")
            tmp.close()
            name.replace(path)
        finally:
            name.unlink(missing_ok=True)


def run_batch(targets: list[list[str]], settings: dict, output: Path, *,
              jobs: int = 1, resume: bool = False) -> dict:
    if output.exists():
        if not resume:
            raise ValueError("output already exists; use --resume or choose a new output")
        report = json.loads(output.read_text())
        if (report["settings"] != settings
                or [target["literals"] for target in report["targets"]] != targets):
            raise ValueError("checkpoint has different targets or settings; choose a new output")
    else:
        report = {"settings": settings, "targets": [
            {"literals": literals, "attempts": []} for literals in targets
        ]}
        save_report(output, report)

    with ThreadPoolExecutor(max_workers=jobs) as executor:
        for size in settings["sizes"]:
            pending = {}
            for target in report["targets"]:
                attempts = target["attempts"]
                if any(a["n"] == size for a in attempts):
                    continue
                if not settings["all_sizes"] and any(a["status"] == "witnessed" for a in attempts):
                    continue
                pending[executor.submit(attempt, target["literals"], size, settings)] = target
            for future in as_completed(pending):
                pending[future]["attempts"].append(future.result())
                save_report(output, report)
    return report


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("gaps", type=Path, help="projected gap list or frontier report")
    parser.add_argument("--sizes", type=int, nargs="+", required=True, help="point counts to try in order")
    parser.add_argument("--timeout-seconds", type=float, default=10,
                        help="hard wall-clock limit for each assignment and size (default: 10)")
    parser.add_argument("--model-limit", type=int, default=100, help="Z3 model limit per trial")
    parser.add_argument("--height", type=int, help="upper bound on the number of points in a chain")
    parser.add_argument("--random-seed", type=int, default=0)
    parser.add_argument("--solver", choices=SOLVERS, default="smt", help="Z3 strategy used by each worker")
    parser.add_argument("--jobs", type=int, default=1, help="maximum simultaneous search processes")
    parser.add_argument("--known", type=Path, help="exclude profiles in this witness report")
    parser.add_argument("--all-sizes", action="store_true", help="continue after finding a witness")
    parser.add_argument("--resume", action="store_true", help="skip attempts in a matching checkpoint")
    parser.add_argument("-o", "--output", type=Path, required=True)
    args = parser.parse_args()
    try:
        if not isfinite(args.timeout_seconds) or args.timeout_seconds <= 0:
            raise ValueError("timeout must be finite and positive")
        if min(args.sizes) < 0 or args.random_seed < 0 or (args.height is not None and args.height < 0):
            raise ValueError("sizes, height and random seed must be nonnegative")
        if min(args.jobs, args.model_limit) < 1:
            raise ValueError("jobs and model limit must be positive")
        if args.output.resolve() in {path.resolve() for path in (args.gaps, args.known) if path is not None}:
            raise ValueError("the output must be separate from the input files")
        known = None
        if args.known:
            known = {"path": str(args.known.resolve()), "sha256": sha256(args.known.read_bytes()).hexdigest()}
        settings = {
            "sizes": list(dict.fromkeys(args.sizes)), "timeout_seconds": args.timeout_seconds,
            "model_limit": args.model_limit, "height": args.height, "random_seed": args.random_seed,
            "known": known, "all_sizes": args.all_sizes,
        }
        if args.solver != "smt":
            settings["solver"] = args.solver
        report = run_batch(load_targets(args.gaps), settings, args.output, jobs=args.jobs, resume=args.resume)
    except (OSError, ValueError, KeyError, TypeError) as error:
        parser.error(str(error))

    trials = [attempt for target in report["targets"] for attempt in target["attempts"]]
    witnessed = sum(any(a["status"] == "witnessed" for a in t["attempts"]) for t in report["targets"])
    timeouts = sum(a["status"] == "hard-timeout" for a in trials)
    errors = sum(a["status"] == "worker-error" for a in trials)
    print(f"{witnessed}/{len(report['targets'])} targets witnessed across {len(trials)} trials "
          f"({timeouts} hard timeouts, {errors} worker errors). Report: {args.output}")
    if errors:
        sys.exit(1)


if __name__ == "__main__":
    main()
