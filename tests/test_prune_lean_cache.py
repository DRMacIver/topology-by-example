from pathlib import Path
import subprocess
import sys


def test_prune_respects_library_source_directories(tmp_path):
    package = tmp_path / "lean"
    package.mkdir()
    (package / "lakefile.toml").write_text(
        '[[lean_lib]]\nname = "Local"\n[[lean_lib]]\nname = "Imported"\nsrcDir = "Other"\n'
    )
    for source in ("Local.lean", "Other/Imported/Kept.lean"):
        path = package / source
        path.parent.mkdir(exist_ok=True, parents=True)
        path.touch()

    build = package / ".lake/build"
    artifacts = {}
    for module in ("Local", "Imported/Kept", "Imported/Gone"):
        for pattern in ("lib/lean/{}.trace", "lib/lean/{}.olean.private", "ir/{}.c"):
            path = build / pattern.format(module)
            path.parent.mkdir(exist_ok=True, parents=True)
            path.touch()
            artifacts[path] = module != "Imported/Gone"

    script = Path(__file__).resolve().parents[1] / "tools/prune_lean_cache.py"
    subprocess.run([sys.executable, script], cwd=tmp_path, check=True)
    for path, kept in artifacts.items():
        assert path.exists() == kept, path
