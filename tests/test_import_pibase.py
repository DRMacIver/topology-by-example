"""Tests for tools/import_pibase.py on a synthetic clone (never on pi-Base data)."""

import importlib.util
import os
import shutil
import subprocess
from pathlib import Path

import pytest
import yaml

from topology_by_example import REPO_ROOT
from topology_by_example.pibase import load_pibase, validate_pibase

SCRIPT = REPO_ROOT / "tools" / "import_pibase.py"

pytestmark = pytest.mark.skipif(shutil.which("git") is None, reason="git is not installed")


def load_tool():
    spec = importlib.util.spec_from_file_location("import_pibase", SCRIPT)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


FILES = {
    "LICENSE.md": "Toy licence text.\n",
    "CITATION.cff": "cff-version: 1.2.0\ntitle: toy\n",
    "properties/P000002.md": "---\nuid: P000002\nname: Sticky\n---\n\nOpen sets adhere.\n",
    "properties/P000001.md": (
        "---\nuid: P000001\nname: Wobbly\naliases:\n  - W\nrefs:\n  - zb: 0389.54004\n    name: Ref\n"
        "  - wikipedia: Cofinality#Ordinals\n    name: Wiki\nslug: wobbly\n---\n\nEvery point wobbles.  \nSecond line.\n\n"
    ),
    "spaces/S000001/README.md": (
        "---\nuid: S000001\nname: The point\ncounterexamples_id: 1\nambiguous_construction: true\n"
        "# additional_axioms: CH\n---\nOne point.\n"
    ),
    "spaces/S000001/properties/P000001.md": "---\nspace: S000001\nproperty: P000001 # wobbly\nvalue: true\n---\nIt wobbles.\n",
    "spaces/S000001/properties/P000002.md": "---\nspace: S000001\nproperty: P000002\nvalue: false\n---\nNo.\n",
    "spaces/S000002/README.md": "---\nuid: S000002\nname: The pair\ncounterexamples_id: null\n---\nTwo points.\n",
    "theorems/T000001.md": (
        "---\nuid: T000001\nif:\n  and:\n    - P000001: true\n    - P000002: false\nthen:\n  P000001: true\n"
        "# deprecatedBy:\n#   - T000002\n---\nTrivially.\n"
    ),
}


def make_clone(root: Path) -> Path:
    clone = root / "clone"
    for name, text in FILES.items():
        path = clone / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding="utf-8")
    env = dict(
        os.environ,
        GIT_AUTHOR_NAME="t",
        GIT_AUTHOR_EMAIL="t@example.invalid",
        GIT_COMMITTER_NAME="t",
        GIT_COMMITTER_EMAIL="t@example.invalid",
        GIT_AUTHOR_DATE="2020-01-01T00:00:00+00:00",
        GIT_COMMITTER_DATE="2020-01-01T00:00:00+00:00",
    )
    # The fixture copies .git immediately. A background maintenance process
    # can remove its lock file in the middle of shutil.copytree.
    commit = ["-c", "maintenance.auto=false", "commit", "-q", "-m", "toy"]
    for cmd in (["init", "-q"], ["add", "-A"], commit):
        subprocess.run(["git", "-c", "commit.gpgsign=false", "-C", str(clone), *cmd], check=True, env=env)
    return clone


@pytest.fixture(scope="module")
def _base_clone(tmp_path_factory):
    return make_clone(tmp_path_factory.mktemp("pibase-base"))


@pytest.fixture
def clone(_base_clone, tmp_path):
    dst = tmp_path / "clone"
    shutil.copytree(_base_clone, dst)
    return dst


def test_import_converts_faithfully(clone, tmp_path):
    tool = load_tool()
    out = tmp_path / "out"
    assert tool.main(["--clone", str(clone), "--out", str(out), "--import-date", "2020-01-02"]) == 0
    snap = yaml.safe_load((out / "snapshot.yaml").read_text())
    assert snap["counts"] == {"properties": 2, "spaces": 2, "theorems": 1, "traits": 2}
    assert len(snap["commit"]) == 40 and snap["commit_date"].startswith("2020-01-01")
    assert snap["import_date"] == "2020-01-02" and snap["import_notes"] == []

    props = yaml.safe_load((out / "properties.yaml").read_text())
    assert [p["uid"] for p in props] == ["P000001", "P000002"]  # sorted
    p1 = props[0]
    assert p1["refs"][0] == {"zb": "0389.54004", "name": "Ref"}  # stays text, not a float
    assert p1["extra"] == {"slug": "wobbly"}
    assert "front_matter_comments" not in p1  # the '#' in a URL is not a comment
    assert p1["description"] == "Every point wobbles.  \nSecond line."  # trimmed only at the ends

    spaces = yaml.safe_load((out / "spaces.yaml").read_text())
    assert spaces[0]["counterexamples_id"] == 1 and spaces[0]["ambiguous_construction"] is True
    assert spaces[0]["front_matter_comments"] == ["# additional_axioms: CH"]
    assert spaces[1]["counterexamples_id"] is None

    traits = yaml.safe_load((out / "traits.yaml").read_text())
    assert traits[0]["value"] is True and traits[1]["value"] is False
    assert traits[0]["front_matter_comments"] == ["property: P000001 # wobbly"]
    assert traits[0]["property"] == "P000001"

    theorems = yaml.safe_load((out / "theorems.yaml").read_text())
    assert theorems[0]["if"] == {"and": [{"P000001": True}, {"P000002": False}]}
    assert theorems[0]["front_matter_comments"] == ["# deprecatedBy:", "#   - T000002"]
    assert (out / "LICENSE.md").read_text() == FILES["LICENSE.md"]

    pb = load_pibase(out)
    assert validate_pibase(pb) == []


def test_import_is_deterministic_and_check(clone, tmp_path):
    tool = load_tool()
    a, b = tmp_path / "a", tmp_path / "b"
    for out in (a, b):
        assert tool.main(["--clone", str(clone), "--out", str(out), "--import-date", "2020-01-02"]) == 0
    for f in tool.GENERATED_FILES:
        assert (a / f).read_bytes() == (b / f).read_bytes()
    assert tool.main(["--clone", str(clone), "--out", str(a), "--import-date", "2020-01-02", "--check"]) == 0
    (a / "traits.yaml").write_text("[]\n")
    assert tool.main(["--clone", str(clone), "--out", str(a), "--import-date", "2020-01-02", "--check"]) == 1


def test_import_leaves_hand_written_files(clone, tmp_path):
    tool = load_tool()
    out = tmp_path / "out"
    out.mkdir()
    (out / "README.md").write_text("ours\n")
    tool.main(["--clone", str(clone), "--out", str(out), "--import-date", "2020-01-02"])
    assert (out / "README.md").read_text() == "ours\n"


def test_import_records_notes(clone, tmp_path):
    tool = load_tool()
    p = clone / "spaces/S000001/properties/P000002.md"
    p.write_text(p.read_text().replace("value: false", "value: perhaps"))
    out = tmp_path / "out"
    tool.main(["--clone", str(clone), "--out", str(out), "--import-date", "2020-01-02"])
    notes = yaml.safe_load((out / "snapshot.yaml").read_text())["import_notes"]
    assert any("expected a boolean" in n for n in notes)
    assert any("'value' should be a boolean" in p for p in validate_pibase(load_pibase(out)))


def test_import_rejects_non_clone(tmp_path, capsys):
    tool = load_tool()
    assert tool.main(["--clone", str(tmp_path), "--out", str(tmp_path / "out")]) == 2
    assert "does not look like a clone" in capsys.readouterr().err


def test_import_rejects_malformed_front_matter(clone, tmp_path, capsys):
    tool = load_tool()
    (clone / "theorems/T000002.md").write_text("no front matter\n")
    assert tool.main(["--clone", str(clone), "--out", str(tmp_path / "out")]) == 2
    assert "front-matter" in capsys.readouterr().err
