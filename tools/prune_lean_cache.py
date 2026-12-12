"""Remove cached Lean artifacts only when their module has no remaining source."""

from pathlib import Path
import tomllib


def prune(package: Path) -> None:
    config = tomllib.loads((package / "lakefile.toml").read_text())
    source = package / config.get("srcDir", ".")
    # Module names omit the library's srcDir, including for imported proofs.
    roots = {source / lib.get("srcDir", ".") for lib in config["lean_lib"]}
    build = package / ".lake/build"
    lib = build / "lib/lean"
    for trace in lib.rglob("*.trace"):
        module = trace.relative_to(lib).with_suffix("")
        if any((root / module.with_suffix(".lean")).is_file() for root in roots):
            continue
        print(f"pruning {module}")
        for directory in (lib, build / "ir"):
            base = directory / module
            for artifact in base.parent.glob(f"{base.name}.*"):
                if artifact.is_file():
                    artifact.unlink()


if __name__ == "__main__":
    prune(Path("lean"))
