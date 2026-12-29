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


def test_public_question_check_rejects_a_reversed_sign():
    public = ["Mathlib.Topology.Order"]
    body = ["and", "Nonempty X", ["not", "IsEmpty X"]]
    expected = ["existsSpace", body]
    printed = "∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ ¬IsEmpty X"
    run_checks([claim("correct", [], ["=", printed, expected], "rfl")], public, public_imports=True)
    changed = printed.replace("¬", "")
    with pytest.raises(subprocess.CalledProcessError):
        run_checks([claim("changed", [], ["=", changed, expected], "rfl")], public, public_imports=True)


def _private_row_claim():
    return claim(
        "private",
        [],
        "List.range (2 * 0) = (List.range 0).flatMap fun s => [Nat.bit false s, Nat.bit true s]",
        "TopologyByExample.Slices.Row.range_two_mul 0",
    )


def test_trusted_probe_can_request_one_direct_import_all():
    rows = "TopologyByExample.Slices.Open"
    checks = [_private_row_claim(), claim("wrong", [], "False", "TopologyByExample.Slices.Row.range_two_mul 0")]
    assert run_checks(checks, [rows], "probe", public_imports=True) == {}
    assert run_checks(checks, [rows], "probe", public_imports=True, import_all=[rows]) == {"private": None}
    with pytest.raises(ValueError, match="only available for proof probes"):
        run_checks(checks, [rows], public_imports=True, import_all=[rows])

    lindelof = "Mathlib.Topology.Compactness.Lindelof"
    checks.append(claim("public", [], "IsLindelof (∅ : Set ℕ)", "isLindelof_empty"))
    assert run_checks(checks, [rows], "probe", public_imports=True, import_all=[lindelof]) == {"public": None}


@pytest.mark.skipif(
    not (LEAN_DIR / ".lake/build/lib/lean/TopologyByExample.olean").is_file()
    or not (LEAN_DIR / ".lake/build/ir/TopologyByExample.setup.json").is_file(),
    reason="the early CI check can run before Lake builds the library root",
)
def test_import_all_alongside_the_library_root_and_its_public_import_plan():
    # Both private lemmas are in dependencies of the ordinary root import.
    # Loading private artifacts for the entire root can exhaust file mappings.
    ordinary = ["TopologyByExample", "Mathlib.Topology.Compactness.Lindelof"]
    full = ["TopologyByExample.Slices.Open", "TopologyByExample.Slices.Sparse"]
    checks = [
        claim("root", [], None, "TopologyByExample.Slices.S1.exists_topCat_realises_iff_consistent"),
        claim("public", [], "IsLindelof (∅ : Set ℕ)", "isLindelof_empty"),
        _private_row_claim(),
        claim(
            "sparse",
            [],
            "((0 : ℕ) ||| 1 <<< 0).testBit 0 = true ↔ (0 : ℕ).testBit 0 = true ∨ (0 : ℕ) = 0",
            "TopologyByExample.Slices.Sparse.Certificate.testBit_or_one_shiftLeft 0 0 0",
        ),
    ]
    assert run_checks(checks, ordinary, "probe", public_imports=True, import_all=full) == {
        "root": None, "public": None, "private": None, "sparse": None,
    }


def test_frontier_proofs_require_the_submitted_direction(tmp_path):
    from topology_by_example.frontier_dataset import verify_answers

    # Two predicates on the same space. The first conjunction holds on a
    # singleton. The second would require a point of an empty space.
    # Repeat the two synthetic statements in the same checker invocation
    # to test the very same terms with YES and NO reversed.
    singleton = "∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ ¬IsEmpty X"
    impossible = "∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ IsEmpty X"
    key = [dict(blind_id=i, order_rank=i, literals=["nonempty", "~empty" if i % 2 else "empty"])
           for i in range(1, 5)]
    path = tmp_path / "questions.jsonl"
    path.write_text("".join(
        json.dumps(dict(row, lean_statement=statement)) + "\n"
        for row, statement in zip(key, [singleton, impossible] * 2, strict=True)
    ))
    witness = "⟨Unit, ⊥, ⟨()⟩, fun h => h.false ()⟩"
    refutation = "fun ⟨_, _, ⟨x⟩, h⟩ => h.false x"
    ratings = [
        dict(blind_id=4, answer="YES", lean_proof=refutation),
        dict(blind_id=3, answer="NO", lean_proof=witness),
        dict(blind_id=2, answer="NO", lean_proof=refutation),
        dict(blind_id=1, answer="YES", lean_proof=witness),
    ]
    results = verify_answers(path, key, ratings, ["Mathlib.Topology.Order"])
    assert [row["verified"] for row in results] == [True, True, False, False]


def test_stream_keeps_imports_and_checks_each_revision(tmp_path):
    modules = tmp_path / "imports.json"
    modules.write_text(json.dumps([MODULE]))
    batches = [
        [claim("answer", [], "True", "by sorry")],
        [
            claim(
                "unicode",
                [],
                "False",
                "by\n  have hπ : True ∧ True := ⟨True.intro, True.intro⟩\n"
                "  simp only [and_self, or_self] at hπ\n  exact hπ",
            )
        ],
        # Lean's suggested argument names refer to byte offsets in the proof.
        [claim("answer", [], "True ∧ True", "And.intro (typo := True.intro) True.intro")],
        [claim("answer", [], "True", "True.intro")],
        [claim("answer", [], "False", "True.intro")],
        [],
    ]
    result = subprocess.run(
        ["lake", "env", "lean", "--run", "../tools/check_catalogue.lean", "-", modules, "stream", "--public"],
        input="".join(json.dumps(batch) + "\n" for batch in batches),
        text=True,
        cwd=LEAN_DIR,
        capture_output=True,
    )
    assert result.returncode == 1
    assert "PANIC" not in result.stderr
    assert "unicode: 4:3:" in result.stderr and "hπ" in result.stderr
    assert "answer: 1:1:" in result.stderr
    assert "Invalid argument name" in result.stderr
    assert [json.loads(line) for line in result.stdout.splitlines()] == [
        {"failures": 1},
        {"failures": 1},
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
