"""Share warm Lean builds between git worktrees or seed from GitHub Releases.

Examples (from the repository root):
  uv run tools/lean_cache.py seed [--from PATH] [--dry-run]
  uv run tools/lean_cache.py seed [--from-release [TAG]] [--for MODULE_OR_PATH ...]
  uv run tools/lean_cache.py seed [--subsystems core,forcing] [--dry-run]
  uv run tools/lean_cache.py build [lake build arguments...]
  uv run tools/lean_cache.py build --no-publish TopologyByExample.Wip.Example
  uv run tools/lean_cache.py status
  uv run tools/lean_cache.py prune | clean

`seed` gives a worktree without `lean/.lake` a copy-on-write clone of the `lean/.lake` of the
closest compatible checkout (same toolchain, manifest and Mathlib snapshot, fewest differing
files under `lean/`), then runs `lake exe cache get`, which should find nothing to do. When
no local donor checkout exists (such as in a cloud sandbox), on Linux x86_64 it falls back to
downloading prebuilt subsystem archives and toolchain/dependencies from GitHub Releases.

Cloning uses `cp -c -R` on macOS (APFS) and `cp --reflink=auto -R` on Linux (a plain copy on
filesystems without reflinks). Elsewhere, or if the clone fails, it falls back to a plain copy in
Python and says how much space that takes; `--copy-mode plain` forces that path.

`build` runs `lake build --wfail` reading (never writing) Lake's local artifact cache in an
explicit directory, then, only if that build passed, publishes our own modules to the cache with
`lake build --no-build`. A cache hit replays no messages, so the cache must hold only modules
from a build that passed `--wfail`. Dependencies (Mathlib and the rest) are never published:
the publish step reads a generated copy of `lakefile.toml` that enables the cache for the root
package only, and sets `LAKE_ARTIFACT_CACHE=false` for everything else.

The cache directory is `LAKE_CACHE_DIR` if set, else `TBE_LAKE_CACHE_DIR`, else
`$XDG_CACHE_HOME/topology-by-example/lake` (`~/.cache/...` without `XDG_CACHE_HOME`). A plain
`lake build` never sets it, so it is unaffected.
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import sys
import tomllib

_TOOLS_DIR = str(Path(__file__).resolve().parent)
if _TOOLS_DIR not in sys.path:
    sys.path.insert(0, _TOOLS_DIR)
import lean_release  # noqa: E402

ROOT = Path(__file__).resolve().parents[1]
LEAN = ROOT / "lean"
PUBLISH_CONFIG = ".lake/tbe-publish-lakefile.toml"
# Package-level options the publish step prepends to a copy of lakefile.toml.
PUBLISH_OPTIONS = "enableArtifactCache = true\nrestoreAllArtifacts = true\n"
# Arguments the wrapper controls itself.
RESERVED = ("--fail-level", "--file", "-f", "--dir", "-d", "--iofail", "--wfail")


def warn(message: str) -> None:
    print(f"lean_cache: {message}", file=sys.stderr)


def git(*args: str, cwd: Path = ROOT) -> str:
    return subprocess.run(["git", "--no-optional-locks", *args], cwd=cwd, check=True,
                          capture_output=True, text=True).stdout


# ---------------------------------------------------------------------------- seed


@dataclass(frozen=True)
class Checkout:
    path: Path
    head: str | None


def worktrees(porcelain: str) -> list[Checkout]:
    """Parse `git worktree list --porcelain` (the main checkout comes first)."""
    found = []
    for block in porcelain.strip().split("\n\n"):
        fields = dict(line.split(" ", 1) if " " in line else (line, "")
                      for line in block.splitlines())
        if "worktree" in fields and "bare" not in fields:
            found.append(Checkout(Path(fields["worktree"]), fields.get("HEAD")))
    return found


VENDOR = Path("vendor/mathlib")


def compatible(ours: Path, donor: Path) -> bool:
    """Same toolchain and manifest byte for byte, and a build to copy."""
    if not (donor / ".lake/build").is_dir() or not (donor / ".lake/packages").is_dir():
        return False
    inputs = [Path("lean-toolchain"), Path("lake-manifest.json")]
    if (ours / VENDOR).exists() or (donor / VENDOR).exists():
        inputs.append(VENDOR / "snapshot.json")
        if not (donor / VENDOR / ".lake/build").is_dir():
            return False
    for name in inputs:
        try:
            if (ours / name).read_bytes() != (donor / name).read_bytes():
                return False
        except OSError:
            return False
    return True


def relevant(name: str) -> bool:
    """Only our build products. Vendor compatibility is checked separately."""
    return (name.startswith("lean/") and not name.startswith(("lean/Textbooks/", "lean/vendor/"))
            and not name.endswith(".md"))


def differing(checkout: Checkout, ours: str) -> set[str]:
    """Files under lean/ differing between the donor's working tree and our HEAD."""
    names = set()
    if checkout.head:
        names.update(git("diff", "--name-only", checkout.head, ours, "--", "lean").split())
    status = git("status", "--porcelain", "--untracked-files=all", "--", "lean",
                 cwd=checkout.path)
    names.update(line[3:].split(" -> ")[-1] for line in status.splitlines())
    return {name for name in names if relevant(name)}


def trace_paths(lean: Path, sources: list[str]) -> dict[str, Path]:
    """Each tracked module source (`lean/...`) with its trace file relative to `.lake/build`."""
    config = tomllib.loads((lean / "lakefile.toml").read_text())
    roots = sorted({lib.get("srcDir", ".") for lib in config.get("lean_lib", [])},
                   key=lambda root: -len(Path(root).parts) if root != "." else 0)
    traces = {}
    for name in sources:
        relative = Path(name).relative_to("lean")
        for root in roots:
            if root == "." or relative.parts[:len(Path(root).parts)] == Path(root).parts:
                module = relative if root == "." else relative.relative_to(root)
                traces[name] = Path("lib/lean") / module.with_suffix(".trace")
                break
    return traces


def cold_in(donor: Path, traces: dict[str, Path]) -> set[str]:
    """Sources the donor never built. (Times say nothing: a seeded build predates its sources.
    Whether a donor's build is stale against its own tree is left to Lake.)"""
    return {name for name, trace in traces.items() if not (donor / ".lake/build" / trace).exists()}


def rank(scored: list[tuple[int, Path]]) -> list[tuple[int, Path]]:
    return sorted(scored, key=lambda item: (item[0], str(item[1])))


def candidates(ours: Path) -> list[tuple[int, Path]]:
    """Compatible checkouts by the number of our sources each donor's build would not cover."""
    head = git("rev-parse", "HEAD").strip()
    sources = [name for name in git("ls-files", "--", "lean/*.lean").splitlines() if relevant(name)]
    traces = trace_paths(ours, sources)
    scored = []
    for checkout in worktrees(git("worktree", "list", "--porcelain")):
        if checkout.path.resolve() == ROOT.resolve():
            continue
        if not compatible(ours, checkout.path / "lean"):
            continue
        try:
            gaps = differing(checkout, head) | cold_in(checkout.path / "lean", traces)
        except subprocess.CalledProcessError as error:
            warn(f"skipping {checkout.path}: {error.stderr.strip()}")
            continue
        scored.append((len(gaps), checkout.path))
    return rank(scored)


def clone_command(source: Path, target: Path) -> list[str] | None:
    """A copy-on-write clone where the platform's cp has one (None: copy in Python)."""
    if shutil.which("cp") is None:
        return None
    if platform.system() == "Darwin":
        return ["cp", "-c", "-R", str(source), str(target)]
    if platform.system() == "Linux":  # GNU cp copies plainly where reflinks are unsupported
        return ["cp", "--reflink=auto", "-R", str(source), str(target)]
    return None


def tree_size(path: Path) -> int:
    total = 0
    for directory, _, files in os.walk(path):
        for name in files:
            try:
                total += os.lstat(os.path.join(directory, name)).st_size
            except OSError:
                pass
    return total


def clone_cache(source: Path, target: Path, *, plain: bool, dry_run: bool) -> None:
    """Install a clone only after the full copy has succeeded."""
    temporary = target.with_name(f".lake.seed-{os.getpid()}")
    command = None if plain else clone_command(source, temporary)
    print("$ " + " ".join(command) if command else f"plain copy of {source}")
    if dry_run:
        return
    try:
        cloned = command is not None and subprocess.run(command).returncode == 0
        if not cloned:
            if command:
                warn("copy-on-write clone failed; falling back to a plain copy")
            shutil.rmtree(temporary, ignore_errors=True)
            print(f"note: a full copy, not a clone: it needs about {gib(tree_size(source))} "
                  "of free space", flush=True)
            shutil.copytree(source, temporary, symlinks=True)
        os.rename(temporary, target)
    except BaseException:
        shutil.rmtree(temporary, ignore_errors=True)
        raise


def _env_with_elan(base: dict[str, str] | None = None) -> dict[str, str]:
    env = dict(os.environ if base is None else base)
    if shutil.which("lake", path=env.get("PATH")) is None:
        elan_bin = lean_release._elan_home() / "bin"
        if (elan_bin / "lake").is_file():
            env["PATH"] = f"{elan_bin}{os.pathsep}{env.get('PATH', '')}"
    return env


def seed(args: argparse.Namespace) -> int:
    source = getattr(args, "source", None)
    from_release = getattr(args, "from_release", None)
    no_release = getattr(args, "no_release", False)
    subsystems = getattr(args, "subsystems", None)
    for_targets = getattr(args, "for_targets", None)
    repo = getattr(args, "repo", None)
    force = getattr(args, "force", False)
    copy_mode = getattr(args, "copy_mode", "auto")
    dry_run = getattr(args, "dry_run", False)

    if source and (from_release is not None or subsystems or for_targets):
        warn("--from cannot be combined with --from-release, --subsystems, or --for")
        return 2
    if no_release and from_release is not None:
        warn("--no-release cannot be combined with --from-release")
        return 2
    if subsystems and for_targets:
        warn("--subsystems and --for cannot be used together")
        return 2

    release_tag = None if from_release in (None, "__auto__") else from_release
    target = LEAN / ".lake"
    exists = target.exists() or target.is_symlink()

    if from_release is not None or (exists and (subsystems or for_targets) and not no_release):
        try:
            return lean_release.seed_from_release(
                LEAN,
                repo=repo,
                release_tag=release_tag,
                subsystems=subsystems,
                for_targets=for_targets,
                dry_run=dry_run,
                force=force,
            )
        except (RuntimeError, OSError, ValueError) as error:
            warn(str(error))
            return 1

    if exists:
        warn(f"{target} already exists; seed only fills a worktree without one "
             "(to finish an interrupted download, pass --from-release)")
        return 1
    if source:
        source_path = Path(source).expanduser().resolve()
        donor = source_path if (source_path / ".lake").is_dir() else source_path / "lean"
        if not compatible(LEAN, donor):
            warn(f"{donor} has no .lake/build and .lake/packages, or a different "
                 "toolchain, manifest or vendored Mathlib build")
            return 1
        print(f"donor: {donor.parent if donor.name == 'lean' else donor} (given)")
    else:
        try:
            ranked = candidates(LEAN)
        except subprocess.CalledProcessError:
            ranked = []
        if not ranked:
            if no_release:
                warn("no checkout with a matching toolchain, manifest and build; "
                     "run `(cd lean && lake exe cache get && lake build)` instead")
                return 1
            print("lean_cache: no compatible local checkout found; seeding from GitHub Releases",
                  flush=True)
            try:
                return lean_release.seed_from_release(
                    LEAN,
                    repo=repo,
                    release_tag=None,
                    subsystems=subsystems,
                    for_targets=for_targets,
                    dry_run=dry_run,
                    force=force,
                )
            except (RuntimeError, OSError, ValueError) as error:
                warn(str(error))
                return 1
        count, path = ranked[0]
        print(f"donor: {path} ({count} of our sources differ there or were never built there)")
        for other_count, other in ranked[1:6]:
            print(f"  runner-up: {other} ({other_count})")
        donor = path / "lean"
    # A user may already have fetched the vendored artifacts. Never overwrite them.
    vendor = LEAN / VENDOR / ".lake"
    if (LEAN / VENDOR).is_dir() and not (vendor.exists() or vendor.is_symlink()):
        clone_cache(donor / VENDOR / ".lake", vendor,
                    plain=copy_mode == "plain", dry_run=dry_run)
    clone_cache(donor / ".lake", target, plain=copy_mode == "plain", dry_run=dry_run)
    if dry_run:
        return 0
    if "mathlib" in manifest_packages(LEAN):  # Mathlib's prebuilt oleans; normally a no-op here
        subprocess.run(["lake", "exe", "cache", "get"], cwd=LEAN, env=_env_with_elan(), check=True)
    print("seeded lean/.lake; next: uv run tools/lean_cache.py build")
    return 0


# --------------------------------------------------------------------------- build


def cache_dir() -> Path:
    value = os.environ.get("LAKE_CACHE_DIR") or os.environ.get("TBE_LAKE_CACHE_DIR")
    if value:
        return Path(value).expanduser()
    base = os.environ.get("XDG_CACHE_HOME")
    root = Path(base).expanduser() if base else Path.home() / ".cache"
    return root / "topology-by-example" / "lake"


def manifest_packages(lean: Path) -> dict[str, dict]:
    path = lean / "lake-manifest.json"
    manifest = json.loads(path.read_text()) if path.is_file() else {}
    return {package["name"]: package for package in manifest.get("packages", [])}


def missing_packages(lean: Path) -> list[str]:
    """Git dependencies of the manifest with no checkout under the packages directory."""
    if not (lean / "lake-manifest.json").is_file():
        return []
    directory = json.loads((lean / "lake-manifest.json").read_text()).get(
        "packagesDir", ".lake/packages")
    return [name for name, package in manifest_packages(lean).items()
            if package.get("type") == "git" and not (lean / directory / name).is_dir()]


def check_arguments(lake_args: list[str]) -> str | None:
    for arg in lake_args:
        if arg.split("=", 1)[0] in RESERVED:
            return f"{arg} is set by the wrapper (it always builds with --wfail)"
    return None


def publish_config(lean: Path) -> str:
    """lakefile.toml with the artifact cache enabled for the root package alone."""
    text = (lean / "lakefile.toml").read_text()
    config = tomllib.loads(text)
    for key in ("enableArtifactCache", "restoreAllArtifacts"):
        if key in config:
            raise ValueError(f"lakefile.toml already sets {key}; "
                             "the publish step cannot override it")
    return PUBLISH_OPTIONS + text


def scope_entries(cache: Path) -> dict[str, int]:
    outputs = cache / "outputs"
    if not outputs.is_dir():
        return {}
    return {scope.name: sum(1 for _ in scope.glob("*.json"))
            for scope in sorted(outputs.iterdir()) if scope.is_dir()}


def build(args: argparse.Namespace, lake_args: list[str]) -> int:
    if problem := check_arguments(lake_args):
        warn(problem)
        return 2
    if missing := missing_packages(LEAN):
        warn(f"dependencies not fetched ({', '.join(missing)}): run `uv run tools/lean_cache.py "
             "seed` or `(cd lean && lake exe cache get)` first")
        return 2
    cache = cache_dir()
    env = _env_with_elan(dict(os.environ, LAKE_CACHE_DIR=str(cache), LAKE_RESTORE_ARTIFACTS="true"))
    # Unset means every package may read the cache and none may write to it.
    env.pop("LAKE_ARTIFACT_CACHE", None)
    if "mathlib" in manifest_packages(LEAN) and subprocess.run(
            ["lake", "build", "--no-build", "--quiet", "Mathlib"], cwd=LEAN, env=env,
            stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL).returncode != 0:
        warn("Mathlib is not fully prebuilt; run `(cd lean && lake exe cache get)` "
             "(never build Mathlib from source)")
        return 2
    print(f"lean_cache: lake build --wfail (reading {cache})", flush=True)
    status = subprocess.run(["lake", "build", "--wfail", *lake_args], cwd=LEAN, env=env).returncode
    if status != 0:
        print(f"lean_cache: build failed ({status}); nothing published", flush=True)
        return status
    if args.no_publish:
        return 0
    try:
        config = publish_config(LEAN)
    except (OSError, ValueError) as error:
        warn(f"WARNING: not published: {error}")
        return 0
    (LEAN / PUBLISH_CONFIG).write_text(config)
    before = scope_entries(cache)
    env["LAKE_ARTIFACT_CACHE"] = "false"
    publish = subprocess.run(["lake", "-f", PUBLISH_CONFIG, "build", "--no-build", "--quiet",
                              *lake_args], cwd=LEAN, env=env, capture_output=True, text=True)
    after = scope_entries(cache)
    added = {scope: after[scope] - before.get(scope, 0) for scope in after
             if after[scope] != before.get(scope, 0)}
    if publish.returncode != 0:
        sys.stderr.write(publish.stdout[-4000:] + publish.stderr[-4000:])
        warn(f"WARNING: publishing to {cache} FAILED ({publish.returncode}); the build itself "
             "passed. Did a source change during the build?")
        return 0
    print(f"lean_cache: published to {cache}: "
          + (", ".join(f"{scope} +{count}" for scope, count in added.items()) or "nothing new"))
    return 0


# ---------------------------------------------------------------------- maintenance


def artifact_stats(cache: Path) -> tuple[int, int, int, int]:
    """Artifact count, their bytes, and those (and their bytes) linked from nowhere else."""
    count = size = alone = alone_size = 0
    artifacts = cache / "artifacts"
    if artifacts.is_dir():
        for entry in os.scandir(artifacts):
            info = entry.stat(follow_symlinks=False)
            count += 1
            size += info.st_size
            if info.st_nlink == 1:
                alone += 1
                alone_size += info.st_size
    return count, size, alone, alone_size


def gib(size: int) -> str:
    return f"{size / 2**30:.2f} GiB"


def status(args: argparse.Namespace) -> int:
    cache = cache_dir()
    print(f"cache: {cache}" + ("" if cache.exists() else " (does not exist)"))
    for scope, count in scope_entries(cache).items():
        print(f"  outputs/{scope}: {count} module builds")
    count, size, alone, alone_size = artifact_stats(cache)
    print(f"  artifacts: {count} files, {gib(size)}; {alone} files ({gib(alone_size)}) "
          "are hard-linked from no build directory (`prune` deletes them)")
    return 0


def referenced(output: Path) -> list[str]:
    data = json.loads(output.read_text()).get("data", {})
    if isinstance(data, str):
        return [data]
    names = []
    for value in data.values() if isinstance(data, dict) else []:
        names.extend(item for item in (value if isinstance(value, list) else [value])
                     if isinstance(item, str))
    return names


def prune(args: argparse.Namespace) -> int:
    """Delete artifacts no build directory links to, then mappings missing an artifact."""
    cache = cache_dir()
    artifacts = cache / "artifacts"
    if not artifacts.is_dir():
        print(f"nothing to prune in {cache}")
        return 0
    removed = freed = 0
    for entry in os.scandir(artifacts):
        info = entry.stat(follow_symlinks=False)
        if info.st_nlink == 1:
            os.unlink(entry.path)
            removed += 1
            freed += info.st_size
    stale = 0
    for output in (cache / "outputs").glob("*/*.json"):
        try:
            names = referenced(output)
        except (OSError, ValueError):
            names = [""]
        if any(not (artifacts / name).is_file() for name in names):
            output.unlink()
            stale += 1
    print(f"pruned {removed} artifacts ({gib(freed)}) and {stale} mappings from {cache}")
    return 0


def clean(args: argparse.Namespace) -> int:
    cache = cache_dir()
    if not cache.exists():
        print(f"{cache} does not exist")
        return 0
    shutil.rmtree(cache)
    print(f"removed {cache} (build directories keep their own hard links)")
    return 0


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = parser.add_subparsers(dest="command", required=True)
    seed_parser = commands.add_parser(
        "seed", help="clone a warm lean/.lake from another checkout or GitHub Releases")
    seed_parser.add_argument("--from", dest="source", metavar="PATH",
                             help="donor checkout (or its lean/ directory)")
    seed_parser.add_argument("--from-release", nargs="?", const="__auto__", metavar="TAG",
                             help="seed from a GitHub Release (latest matching tag if TAG omitted)")
    seed_parser.add_argument("--no-release", action="store_true",
                             help="fail instead of falling back to GitHub Releases")
    seed_parser.add_argument("--subsystems", action="append", metavar="LIST",
                             help="subsystems to restore from release: core, forcing, "
                                  "open-problems, external-libs, or all (default: all)")
    seed_parser.add_argument("--for", dest="for_targets", action="append", metavar="TARGET",
                             help="resolve minimal release subsystems imported by module or path")
    seed_parser.add_argument("--repo", metavar="OWNER/REPO",
                             help="GitHub repository for release downloads (default: origin remote)")
    seed_parser.add_argument("--force", action="store_true",
                             help="re-extract subsystems or allow mismatched build prefix")
    seed_parser.add_argument("--dry-run", action="store_true",
                             help="show the donor or release selection only")
    seed_parser.add_argument("--copy-mode", choices=("auto", "plain"), default="auto",
                             help="auto: copy-on-write clone where available, else a plain copy; "
                                  "plain: always copy in Python (full size)")
    build_parser = commands.add_parser(
        "build", help="lake build --wfail, then publish our modules to the cache if it passed")
    build_parser.add_argument("--no-publish", action="store_true",
                              help="read the cache but do not publish")
    commands.add_parser("status", help="show the cache directory, its entries and size")
    commands.add_parser("prune", help="delete cached artifacts no build directory links to")
    commands.add_parser("clean", help="delete the whole cache directory")
    args, rest = parser.parse_known_args(argv)
    if args.command == "build":
        return build(args, rest)
    if rest:
        parser.error("unrecognized arguments: " + " ".join(rest))
    return {"seed": seed, "status": status, "prune": prune, "clean": clean}[args.command](args)


if __name__ == "__main__":
    sys.exit(main())
