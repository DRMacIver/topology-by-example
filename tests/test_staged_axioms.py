"""Research candidates retain unformalised assumptions without entering verified search."""

import shutil
from pathlib import Path

from topology_by_example.content import load_staged_spaces, space_requirements, validate_content
from topology_by_example.construction_knowledge import lean_only_content
from topology_by_example.remaining import _load_with_staged_theory
from topology_by_example.staging import staged_theory


def test_candidate_axiom_is_loaded_but_not_formalised(tmp_path):
    content = tmp_path / "content"
    shutil.copytree(Path(__file__).parent / "fixtures" / "content", content)
    staging = tmp_path / "staging" / "spaces"
    candidate = staging / "conditional-candidate"
    candidate.mkdir(parents=True)
    (candidate / "index.md").write_text(
        "---\nname: Candidate\nconstruction: base\nrequires: [candidate-assumption]\n"
        "lean: null\n---\nA source-supported conditional candidate.\n"
    )
    (candidate / "alpha.md").write_text(
        "---\nvalue: true\nstatus: claimed\nsources: [{source: toy, locator: example}]\n"
        "---\nA conditional source claim.\n"
    )
    axioms = staging.parent / "theory" / "candidate" / "axioms"
    axioms.mkdir(parents=True)
    (axioms / "candidate-assumption.md").write_text(
        "---\nname: Candidate assumption\nconsistency: Research citation pending.\n"
        "---\nA research assumption whose formal statement is pending.\n"
    )
    theory = staged_theory(staging, content)
    assert not theory.problems
    assert "axioms/candidate-assumption.md" in theory.records
    c = _load_with_staged_theory(content, staging, tmp_path / "overlay")
    assert load_staged_spaces(c, staging=staging) == ["conditional-candidate"]
    assert space_requirements(c, "conditional-candidate") == ("candidate-assumption",)
    assert c.axioms["candidate-assumption"].lean is None
    problems = validate_content(c)
    assert any("an axiom states itself in Lean" in p for p in problems)
    verified = lean_only_content(c)
    assert verified.spaces["conditional-candidate"].values == {}
    assert space_requirements(verified, "conditional-candidate") == ("candidate-assumption",)
    # Staging cannot override a canonical assumption with a different statement.
    (content / "axioms").mkdir(exist_ok=True)
    shutil.copyfile(axioms / "candidate-assumption.md", content / "axioms" / "candidate-assumption.md")
    assert any("already" in p for p in staged_theory(staging, content).problems)
