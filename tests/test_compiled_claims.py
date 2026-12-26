"""Run in the Lean CI job, after building the library."""

import json
import subprocess

import pytest

from topology_by_example.catalogue import LEAN_DIR, claim, run_checks

MODULE = "TopologyByExample.Crosswalk.AssertDecl"
pytestmark = pytest.mark.skipif(
    not (
        LEAN_DIR / ".lake/build/lib/lean/TopologyByExample/Crosswalk/AssertDecl.olean"
    ).exists(),
    reason="requires the built library",
)


def test_reject_bad_proofs_without_poisoning_the_next_record():
    checks = [
        claim("wrong", [], "False", "True.intro"),
        claim("incomplete", [], "False", "by sorry"),
        claim("missing", [], None, "NoSuchDeclaration"),
        claim("malformed", [], "True", "by ("),
        claim("ok", [], "True", "True.intro"),
    ]
    assert run_checks(checks, [MODULE], "probe") == {"ok": None}
    with pytest.raises(subprocess.CalledProcessError):
        run_checks(checks, [MODULE])


def test_stream_keeps_imports_and_checks_each_revision(tmp_path):
    modules = tmp_path / "imports.json"
    modules.write_text(json.dumps([MODULE]))
    batches = [
        [claim("answer", [], "True", "by sorry")],
        [claim("answer", [], "True", "True.intro")],
        [claim("answer", [], "False", "True.intro")],
        [],
    ]
    result = subprocess.run(
        ["lake", "env", "lean", "--run", "../tools/check_catalogue.lean", "-", modules, "stream"],
        input="".join(json.dumps(batch) + "\n" for batch in batches),
        text=True,
        cwd=LEAN_DIR,
        capture_output=True,
    )
    assert result.returncode == 1
    assert [json.loads(line) for line in result.stdout.splitlines()] == [
        {"failures": 1},
        ["answer", None],
        {"failures": 0},
        {"failures": 1},
        {"failures": 0},
    ], result.stderr


def test_award_rejects_wrong_side():
    wrong = dict(
        label="opposite",
        statement="True",
        declaration="True.intro",
        side="disproved",
        forcing="",
        other="",
        negated=False,
    )
    result = subprocess.run(
        ["lake", "env", "lean", "--run", "../tools/check_awards.lean"],
        input=json.dumps([[MODULE], [wrong]]),
        text=True,
        cwd=LEAN_DIR,
        capture_output=True,
    )
    assert result.returncode != 0
    assert "incompatible with disproved" in result.stderr


def test_study_theorems_cannot_be_swapped_or_recounted():
    ns = "TopologyByExample.Slices.S1"
    goal = ["study", ns, 6, "complete", ""]
    checks = [
        claim("correct", [], goal, ns + ".exists_topCat_realises_iff_consistent"),
        claim("swapped", [], goal, ns + ".solve_correct_library"),
        claim(
            "impossible count",
            [],
            ["study", ns, 6, "count", "", 65, 65],
            ns + ".ncard_setOf_realisable",
        ),
    ]
    assert run_checks(checks, [ns + ".Complete"], "probe") == {"correct": None}
