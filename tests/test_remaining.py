"""The "what remains" report, the theory-gap report and the staging workflow, on the synthetic
fixtures (tests/fixtures/content, tests/fixtures/pibase, tests/fixtures/toy); and a smoke test of
the reports on the real data that pins nothing volatile."""

import shutil
from pathlib import Path

import pytest

from topology_by_example import remaining as R
from topology_by_example import staging as S
from topology_by_example.content import evaluate, load_content, load_staged_spaces, space_row, validate_content
from topology_by_example.frontier import Sources
from topology_by_example.merged import merged_view
from topology_by_example.pibase import load_pibase
from topology_by_example.sources import load_source

FIXTURES = Path(__file__).parent / "fixtures"


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def cross(root: Path, pid: str, xids: str) -> None:
    p = root / "properties" / f"{pid}.md"
    p.write_text(p.read_text().replace("---\nname:", f"---\ncross_ids: {xids}\nname:", 1))


@pytest.fixture
def content(tmp_path) -> Path:
    """The toy content with alpha, beta, gamma mapped to the toy π-Base's P4 (smooth), P1 (wobbly)
    and P2 (sticky), and beta, gamma to the toy book's wobbly and sticky. The toy π-Base has
    T1 (very sticky => sticky), T2 (wobbly and sticky => smooth: beta and gamma => alpha, which we
    lack) and T3 (smooth => wobbly: our alpha => beta)."""
    root = tmp_path / "content"
    shutil.copytree(FIXTURES / "content", root)
    cross(root, "alpha", "{pi-base: P000004}")
    cross(root, "beta", "{pi-base: P000001, steen-seebach: wobbly}")
    cross(root, "gamma", "{pi-base: P000002, steen-seebach: sticky}")
    return root


def toy_sources() -> Sources:
    book = load_source(FIXTURES / "toy")
    return Sources(
        pibase=load_pibase(FIXTURES / "pibase"),
        book={(m.space, m.property): m for m in merged_view(book)},
        book_names={s.number: s.name for s in book.spaces},
        book_to_pibase={1: ("S000001",), 2: ("S000002",), 3: ("S000003", "S000005")},
    )


def report(root: Path, target, status: str = "claimed"):
    c = load_content(root)
    idx = R.SourceIndex.build(c, toy_sources())
    (rep,) = R.build_reports(c, idx, [target], status, R.DEFAULT_CONDITIONS)
    return c, idx, rep


# ---------------------------------------------------------------------------
# Propagation


def test_space_theory_propagates_and_detects_conflicts():
    th = R.SpaceTheory([("t1", [("a", False), ("b", True)]),   # a => b
                        ("t2", [("b", False), ("c", False), ("d", True)]),  # b, c => d
                        ("t3", [("e", False)])])  # not e
    vals, bad = th.closure({"a": True, "c": True})
    assert bad is None and vals == {"a": True, "b": True, "c": True, "d": True, "e": False}
    vals, bad = th.closure({"d": False, "c": True})  # contrapositive through t2 then t1
    assert bad is None and vals["b"] is False and vals["a"] is False
    _, bad = th.closure({"a": True, "c": True, "d": False})
    assert bad in ("t1", "t2")
    # extra clauses join the propagation
    vals, bad = th.closure({"x": True}, [("t4", [("x", False), ("a", True)])])
    assert bad is None and "d" not in vals and vals["b"] is True


# ---------------------------------------------------------------------------
# One space


def test_new_space_from_pibase(content):
    target = R.new_target(toy_sources(), "S000001", None)
    assert target.where == "new" and target.book == (1,)
    c, idx, rep = report(content, target)
    cells = rep.cells
    assert [cells[p].prediction for p in ("alpha", "beta", "gamma")] == [True, True, True]
    pb = cells["alpha"].pibase[0]
    assert pb["asserted"] is False and pb["theorem"] == "T000002" and pb["chain"] == ["T000001", "T000002"]
    assert cells["beta"].pibase[0]["asserted"] is True
    assert cells["alpha"].book is None  # alpha has no book id
    assert cells["beta"].book == [{"number": 1, "value": "has"}]
    assert rep.settled == 0 and len(rep.to_settle) == 3
    # alpha gives beta (alpha => beta); gamma is needed too
    assert sorted(rep.suggestion) == [("alpha", True), ("gamma", True)]
    nec = {n.property: n for n in rep.necessary}
    assert set(nec) == {"alpha", "gamma"}
    assert nec["alpha"].gap and nec["alpha"].outside == ["P000003"]
    assert nec["alpha"].missing == ["T000001", "T000002"]
    text = R.report_text(c, idx, rep)
    assert "suggested values to assert (greedy, 2)" in text
    js = R.report_json(c, rep)
    assert js["suggestion"]["greedy"] is True and js["settled"] == 0


def test_assumed_values_settle_cells(content):
    target = R.new_target(toy_sources(), "S000001", None, assumed={"alpha": True})
    _, _, rep = report(content, target)
    assert rep.cells["alpha"].how == "assumed" and rep.cells["beta"].ours == "true"
    assert rep.suggestion == [("gamma", True)]


def test_refuted_predictions_are_reported(content):
    write(content / "theorems" / "gamma-implies-alpha.md",
          "---\nname: Gamma implies alpha\nkind: implication\nhypotheses: [gamma]\nconclusion: alpha\n"
          "status: proved\n---\nToy.\n")
    _, _, rep = report(content, R.new_target(toy_sources(), "S000002", None))
    # pi-Base: S2 is sticky (gamma), not wobbly (beta), so not smooth (alpha): our gamma => alpha refutes it
    (x,) = rep.contradictions
    assert "gamma" in x["values"] and len(x["values"]) == 2
    assert x["theorem"] in ("gamma-implies-alpha", "alpha-implies-beta")
    assert rep.cells["gamma"].book == [{"number": 2, "value": "conflict"}]


def test_content_space_disagreement(content):
    idx_path = content / "spaces" / "s011" / "index.md"
    idx_path.write_text(idx_path.read_text().replace("construction: base", "cross_ids: {pi-base: S000003}\n"
                                                                            "construction: base"))
    c = load_content(content)
    target = R.content_target(c, "s011", "content", toy_sources())
    _, _, rep = report(content, target)
    assert rep.settled == 3 and not rep.to_settle
    assert rep.disagreements == ["gamma"]  # S3 is not sticky; we say s011 is gamma
    assert "we say true" in rep.cells["gamma"].note


def test_construction_transfers(content):
    c = load_content(content)
    _, _, rep = report(content, R.content_target(c, "pair", "content", toy_sources()))
    assert rep.construction == "sum(s110, s001)"
    assert rep.construction_gives == space_row(c, "pair").values
    assert rep.settled == 3
    # a new space built by an operator, given on the command line
    t = R.new_target(toy_sources(), None, None, "sum(top, s011)")
    _, _, rep = report(content, t)
    assert rep.construction == "sum(top, s011)"
    assert rep.construction_gives == evaluate(c, ("sum", ("top", "s011"))).values


def test_progress_and_gaps(content):
    c = load_content(content)
    src = toy_sources()
    idx = R.SourceIndex.build(c, src)
    targets = R.all_targets(c, src)
    assert [t.sid for t in targets if t.where == "new"] == ["new-s000001", "new-s000002", "new-s000003",
                                                            "new-s000004", "new-s000005", "new-book-4"]
    reports = R.build_reports(c, idx, targets, "claimed", R.DEFAULT_CONDITIONS)
    text = R.progress_text(c, idx, reports)
    assert "not yet imported: 6 source spaces" in text
    g = R.gap_report(c, idx, reports)
    top = g["theorems"][0]
    assert top["theorem"] == "T000002" and top["settles"] >= 1
    assert top["statement"] == "(beta & gamma) => alpha"
    assert any(x["theorem"] == "T000001" and x["needs"] == ["P000003 (Very sticky)"] for x in g["outside_vocabulary"])
    assert g["missing_implications"] == []
    # a property we do not have yet, named by its pi-Base id: very sticky => sticky is missing
    g = R.gap_report(c, idx, R.build_reports(c, idx, targets, "claimed", R.DEFAULT_CONDITIONS, ["P000003"]),
                     ["P000003"], ["P000003"])
    assert {"implication": "P000003 => gamma"} in g["missing_implications"]
    assert "Caution" in R.gaps_text(g)


# ---------------------------------------------------------------------------
# Staging


def test_scaffold_check_promote(content, tmp_path):
    staging, wip = tmp_path / "staging", tmp_path / "wip"
    files = S.scaffold("toy-new", "Toy new", "S000004", [4], "ToyNew", content=content, staging=staging, wip=wip)
    assert [f.name for f in files] == ["index.md", "ToyNew.lean"]
    lean = files[1].read_text()
    assert "Authors: David R. MacIver" in lean.split("-/")[0]
    assert "Claude" not in lean and "AI disclosure" in lean
    with pytest.raises(ValueError):
        S.scaffold("toy-new", "again", content=content, staging=staging, wip=None)
    # the content loader ignores the staging directory; tools load it on top
    c = load_content(content)
    assert "toy-new" not in c.spaces
    assert load_staged_spaces(c, staging=staging) == ["toy-new"]
    assert c.spaces["toy-new"].cross_ids == {"steen-seebach": [4], "pi-base": "S000004"}
    res = S.check("toy-new", content=content, staging=staging, with_sources=False)
    assert not res.promotable and res.placeholders == ["index.md"] and len(res.open_cells) == 3
    d = staging / "toy-new"
    (d / "index.md").write_text((d / "index.md").read_text().split("## Definition")[0] + "## Definition\n\nToy.\n")
    for pid, v in (("alpha", "true"), ("gamma", "false")):
        write(d / f"{pid}.md", f"---\nvalue: {v}\nstatus: proved\n---\nToy value.\n")
    res = S.check("toy-new", content=content, staging=staging, with_sources=False)
    assert res.promotable, (res.blocking, res.open_cells)
    # the module under Wip/ is a step for the integrator, not a problem with the staged space ...
    assert any("TopologyByExample.Wip.ToyNew" in x and x.startswith("at integration") for x in res.info)
    dest = S.promote("toy-new", staging=staging, content=content, use_git=False)
    assert dest == content / "spaces" / "toy-new" and not d.exists()
    c = load_content(content)
    assert "toy-new" in c.spaces
    # ... but once promoted, the content check reports it until the module is renamed
    assert any("Lean module TopologyByExample.Wip.ToyNew is in the holding directory Wip/" in x
               for x in validate_content(c))


def test_partial_space_is_promotable_without_unknown_files(content, tmp_path):
    staging = tmp_path / "staging"
    S.scaffold("partial", "Partial", content=content, staging=staging, wip=None)
    index = staging / "partial" / "index.md"
    index.write_text(index.read_text().split("## Definition")[0] + "## Definition\n\nA toy space.\n")
    write(staging / "partial" / "alpha.md", "---\nvalue: true\nstatus: proved\n---\nToy proof.\n")
    res = S.check("partial", content=content, staging=staging, with_sources=False)
    assert res.promotable and res.blocking == [] and res.open_cells == ["gamma"]
    dest = S.promote("partial", content=content, staging=staging, use_git=False)
    assert not (dest / "gamma.md").exists()
    c = load_content(content)
    assert space_row(c, "partial").get("alpha") is True
    assert space_row(c, "partial").get("beta") is True
    assert space_row(c, "partial").get("gamma") is None


def test_new_space_cli_refuses_bad_ids(content, tmp_path):
    with pytest.raises(ValueError):
        S.scaffold("Not An Id", "x", content=content, staging=tmp_path / "s", wip=None)
    with pytest.raises(ValueError):
        S.scaffold("s011", "x", content=content, staging=tmp_path / "s", wip=None)


# ---------------------------------------------------------------------------
# Real data (smoke: shapes only)


@pytest.mark.integration
def test_remaining_on_real_data(capsys, real_content, monkeypatch):
    from topology_by_example.content import CONTENT_DIR

    orig_load = R._load_with_staged_theory
    monkeypatch.setattr(
        R,
        "_load_with_staged_theory",
        lambda content, staging, tmp: orig_load(
            content, staging, tmp, base=real_content if Path(content) == CONTENT_DIR else None
        ),
    )
    assert R.main(["--pibase", "S000025", "--format", "json"]) == 0
    import json

    out = json.loads(capsys.readouterr().out)
    assert out["pibase"] == ["S000025"] and out["suggestion"]["greedy"] is True
    assert {"cells", "necessary", "contradictions", "unpredicted"} <= set(out)


# ---------------------------------------------------------------------------
# Families: members in the report, source spaces that are instances, staged families and members


def test_member_report_and_family_instances(content):
    from test_families import make_family

    make_family(content)
    p = content / "spaces" / "mem-a" / "index.md"
    p.write_text(p.read_text().replace("construction: base", "cross_ids: {steen-seebach: [3]}\nconstruction: base"))
    c = load_content(content)
    _, idx, rep = report(content, R.content_target(c, "mem-a", "content", toy_sources()))
    assert rep.cells["alpha"].how == "family value toy-family/alpha"
    assert rep.cells["gamma"].how == "family value toy-family/not-gamma"
    text = R.report_text(c, idx, rep)
    assert "a member of the family toy-family: its row holds for every parameter such that $X$ is huge" in text
    assert R.report_json(c, rep)["hypothesis"] == ["huge"]
    # S000005 is listed among the instances of book example 3, which the member mem-a carries
    src = toy_sources()
    t = R.new_target(src, "S000005", None, c=c)
    assert t.family_instance == [(3, "toy-family", ["mem-a", "mem-b"])]
    _, idx, rep = report(content, t)
    text = R.report_text(c, idx, rep)
    assert "AN INSTANCE OF A FAMILY" in text and "mem-a: every parameter such that $X$ is huge" in text
    assert R.report_json(c, rep)["family_instance"] == [{"book": 3, "family": "toy-family", "members": ["mem-a", "mem-b"]}]
    reports = R.build_reports(c, idx, R.all_targets(c, src), "claimed", R.DEFAULT_CONDITIONS)
    assert "[F: toy-family]" in R.progress_text(c, idx, reports)
    # not an instance: S000001 is book example 1's only space
    assert R.new_target(src, "S000001", None, c=c).family_instance == []
    # once the member lists S000005 among the π-Base spaces its row covers, it is imported: no longer
    # listed as a new source space, and a report on it is the member's
    assert any(t.where == "new" and t.pibase == ("S000005",) for t in R.all_targets(c, src))
    p.write_text(p.read_text().replace("cross_ids: {steen-seebach: [3]}",
                                       "cross_ids: {steen-seebach: [3], pi-base: [S000003, S000005]}"))
    c = load_content(content)
    targets = R.all_targets(c, src)
    assert not any(t.where == "new" and set(t.pibase) & {"S000003", "S000005"} for t in targets)
    assert next(t for t in targets if t.sid == "mem-a").pibase == ("S000003", "S000005")
    assert R.ours_by_source(c, src)[0]["S000005"] == "mem-a"


def test_staged_family_and_member(content, tmp_path):
    staging, wip = tmp_path / "staging" / "spaces", tmp_path / "wip"
    files = S.scaffold_family("toy-fam", "Toy fam", "a toy set $X$", content=content, staging=staging, wip=wip)
    fdir = tmp_path / "staging" / "families" / "toy-fam"
    assert files[0] == fdir / "index.md" and files[1].name == "ToyFam.lean"
    with pytest.raises(ValueError, match="not a condition of the family"):
        S.scaffold("toy-mem", "Toy member", content=content, staging=staging, wip=None, family="toy-fam",
                   hypothesis=["big"], witness={"X": "BigToy"})
    (fdir / "index.md").write_text(
        "---\nname: Toy fam\nparameters: a toy set $X$\nconditions:\n"
        "  - {id: big, statement: \"$X$ is big\", lean: Big X}\n"
        "lean:\n  binders: \"(X : Type u)\"\n  space: ToyFam X\nforms: {subject: a toy fam space}\n---\n"
        "## Definition\n\nA toy family.\n")
    with pytest.raises(ValueError, match="no family"):
        S.scaffold("toy-mem", "Toy member", content=content, staging=staging, wip=None, family="nope")
    S.scaffold("toy-mem", "Toy member", "S000004", content=content, staging=staging, wip=None, family="toy-fam",
               hypothesis=["big"], witness={"X": "BigToy"}, example="a big toy set")
    idx_text = (staging / "toy-mem" / "index.md").read_text()
    assert "family: toy-fam\nhypothesis: [big]\nwitness: {X: \"BigToy\"}" in idx_text
    # tools load the staged family and member on top of the content; the member's type is the family's
    c = load_content(content)
    assert load_staged_spaces(c, staging=staging) == ["toy-mem"]
    assert "toy-fam" in c.families and c.spaces["toy-mem"].lean["type"] == "ToyFam BigToy"
    res = S.check("toy-mem", content=content, staging=staging, with_sources=False)
    assert not res.promotable and "index.md" in res.placeholders and len(res.open_cells) == 3
    d = staging / "toy-mem"
    (d / "index.md").write_text(idx_text.split("## Definition")[0] + "## Definition\n\nToy.\n")
    for pid, v in (("alpha", "true"), ("gamma", "false")):
        write(fdir / "values" / f"{pid}.md", f"---\nproperty: {pid}\nvalue: {v}\nwhen: [big]\nstatus: proved\n---\nToy.\n")
    res = S.check("toy-mem", content=content, staging=staging, with_sources=False)
    assert res.promotable, (res.blocking, res.open_cells, res.placeholders)
    S.promote("toy-mem", staging=staging, content=content, use_git=False)
    assert not fdir.exists() and (content / "families" / "toy-fam" / "values" / "alpha.md").is_file()
    c = load_content(content)
    assert c.members("toy-fam") == ["toy-mem"]
    assert space_row(c, "toy-mem").derivations["alpha"].family == "toy-fam/alpha"


def _write_description(d: Path) -> None:
    """Replace the scaffold's placeholder description, and give the space a subject (it is an argument)."""
    head = (d / "index.md").read_text().split("## Definition")[0]
    head = head.replace("\n---\n", f"\nforms: {{subject: the {d.name}}}\n---\n", 1)
    (d / "index.md").write_text(head + "## Definition\n\nToy.\n")


def _staged_base(staging: Path, content: Path, sid: str = "toy-base") -> None:
    """A complete staged base space (alpha true, gamma false; beta follows from alpha)."""
    S.scaffold(sid, "Toy base", content=content, staging=staging, wip=None)
    d = staging / sid
    _write_description(d)
    for pid, v in (("alpha", "true"), ("gamma", "false")):
        write(d / f"{pid}.md", f"---\nvalue: {v}\nstatus: proved\n---\nToy value.\n")


def test_staged_construction_over_staged_arguments(content, tmp_path, capsys):
    staging = tmp_path / "staging" / "spaces"
    _staged_base(staging, content)
    # a construction over the staged base and over a staged construction over it (recursively)
    for sid, cons in (("toy-sum", "sum(toy-base, s001)"), ("toy-sum2", "sum(toy-sum, toy-base)")):
        S.scaffold(sid, "Toy sum", construction=cons, content=content, staging=staging, wip=None)
        _write_description(staging / sid)
    assert S.staged_arguments("toy-sum2", staging, content) == ["toy-base", "toy-sum"]
    assert S.staged_arguments("toy-sum", staging, content) == ["toy-base"]
    for sid in ("toy-sum", "toy-sum2"):
        res = S.check(sid, content=content, staging=staging, with_sources=False)
        assert res.promotable, (sid, res.blocking, res.open_cells, res.placeholders)
        assert not any("toy-" in x for x in res.elsewhere) and any("toy-base" in x for x in res.info)
    # a problem of the argument is the argument's business, not the construction's
    (staging / "toy-base" / "gamma.md").write_text("---\nvalue: maybe\nstatus: proved\n---\nToy value.\n")
    res = S.check("toy-sum", content=content, staging=staging, with_sources=False)
    assert any("toy-base" in x for x in res.elsewhere)
    assert not any("spaces/toy-base/" in x for x in res.blocking)
    (staging / "toy-base" / "gamma.md").write_text("---\nvalue: false\nstatus: proved\n---\nToy value.\n")
    # `remaining` (all of staging/ on top of the content) derives the construction's row
    c = load_content(content)
    assert set(load_staged_spaces(c, staging=staging)) == {"toy-base", "toy-sum", "toy-sum2"}
    _, _, rep = (None, None, R.build_reports(c, R.SourceIndex.build(c, toy_sources()),
                                             [R.content_target(c, "toy-sum2", "staged", toy_sources())],
                                             "claimed", R.DEFAULT_CONDITIONS)[0])
    assert rep.construction == "sum(toy-sum, toy-base)" and rep.settled == 3
    # promotion refuses a construction whose argument is still staged, naming the one to promote first
    with pytest.raises(ValueError, match="promote toy-base first"):
        S.promote("toy-sum2", staging=staging, content=content, use_git=False)
    assert S.main(["toy-sum", "--promote", "--no-sources", "--content", str(content),
                   "--staging", str(staging), "--wip", str(tmp_path / "wip")]) == 1
    assert "REFUSED" in capsys.readouterr().out and (staging / "toy-sum").is_dir()
    S.promote("toy-base", staging=staging, content=content, use_git=False)
    with pytest.raises(ValueError, match="promote toy-sum first"):
        S.promote("toy-sum2", staging=staging, content=content, use_git=False)
    S.promote("toy-sum", staging=staging, content=content, use_git=False)
    S.promote("toy-sum2", staging=staging, content=content, use_git=False)
    assert {"toy-base", "toy-sum", "toy-sum2"} <= set(load_content(content).spaces)


def test_book_autofill_and_override(content, tmp_path, capsys, monkeypatch):
    import topology_by_example.frontier as F

    monkeypatch.setattr(F, "load_sources", toy_sources)
    staging = tmp_path / "staging" / "spaces"
    common = ["--content", str(content), "--staging", str(staging), "--wip", str(tmp_path / "wip")]
    # filled in from the π-Base id, and said so, with the reason
    assert S.main(["toy-a", "--name", "A", "--pibase", "S000001", *common]) == 0
    out = capsys.readouterr().out
    assert "book example(s) 1 filled in from S000001" in out and "crosswalk maps it" in out
    assert "steen-seebach: [1]" in (staging / "toy-a" / "index.md").read_text()
    # an explicit --book overrides it; an explicit empty one means none
    assert S.main(["toy-b", "--name", "B", "--pibase", "S000002", "--book", "4", *common]) == 0
    assert "filled in" not in capsys.readouterr().out
    assert "steen-seebach: [4]" in (staging / "toy-b" / "index.md").read_text()
    assert S.main(["toy-c", "--name", "C", "--pibase", "S000004", "--book", "", *common]) == 0
    assert "filled in" not in capsys.readouterr().out
    assert "steen-seebach" not in (staging / "toy-c" / "index.md").read_text()


def test_staged_family_in_a_higher_universe(content, tmp_path):
    """A family whose space lives in a higher universe (over `Ordinal.{u}`, the space `Set.Iio o` is
    in `Type (u + 1)`) is not refused by the staging check: the Python check does not read Lean types."""
    staging = tmp_path / "staging" / "spaces"
    S.scaffold_family("toy-ord", "Toy ordinals", "an ordinal $o$", content=content, staging=staging, wip=None)
    fdir = tmp_path / "staging" / "families" / "toy-ord"
    (fdir / "index.md").write_text(
        "---\nname: Toy ordinals\nparameters: an ordinal $o$\nconditions:\n"
        "  - {id: big, statement: \"$o$ is big\", lean: \"Ordinal.omega0 ≤ o\"}\n"
        "lean:\n  binders: \"(o : Ordinal.{u})\"\n  space: Set.Iio o\nforms: {subject: a toy ordinal space}\n---\n"
        "## Definition\n\nA toy family.\n")
    S.scaffold("toy-omega", "Toy omega", content=content, staging=staging, wip=None, family="toy-ord",
               hypothesis=["big"], witness={"o": "Ordinal.omega0.{1}"}, example="omega")
    d = staging / "toy-omega"
    (d / "index.md").write_text((d / "index.md").read_text().split("## Definition")[0] + "## Definition\n\nToy.\n")
    for pid, v in (("alpha", "true"), ("gamma", "false")):
        write(fdir / "values" / f"{pid}.md", f"---\nproperty: {pid}\nvalue: {v}\nwhen: [big]\nstatus: proved\n---\nToy.\n")
    res = S.check("toy-omega", content=content, staging=staging, with_sources=False)
    assert res.promotable, (res.blocking, res.open_cells, res.placeholders)
    c = load_content(content)
    load_staged_spaces(c, staging=staging)
    assert c.spaces["toy-omega"].lean["type"] == "Set.Iio (Ordinal.omega0.{1})"


def test_staged_theory_is_checked_with_a_staged_space(content, tmp_path, capsys):
    """General theory staged in staging/theory/<parcel>/ is added to the check of a staged space: a
    staged theorem settles a cell, and a staged record may link to a staged theorem's page."""
    staging = tmp_path / "staging" / "spaces"
    S.scaffold("toy-th", "Toy th", content=content, staging=staging, wip=None)
    d = staging / "toy-th"
    head = (d / "index.md").read_text().split("## Definition")[0]
    (d / "index.md").write_text(head + "## Definition\n\nToy, not gamma by [the toy theorem]"
                                "(../../theorems/delta-implies-not-gamma.md).\n")
    write(d / "alpha.md", "---\nvalue: true\nstatus: proved\n---\nToy value.\n")
    write(d / "delta.md", "---\nvalue: true\nstatus: proved\n---\nToy fact.\n")
    res = S.check("toy-th", content=content, staging=staging, with_sources=False)
    assert not res.promotable
    parcel = tmp_path / "staging" / "theory" / "P1"
    write(parcel / "properties" / "delta.md",
          "---\nname: Delta\nrole: secondary\nlean: ToyDelta X\nforms: {adjective: delta, predicate: is delta, "
          "negation: is not delta, plural: are delta, plural_negation: are not delta}\n---\nSynthetic toy "
          "property delta; see [the toy theorem](../theorems/delta-implies-not-gamma.md).\n")
    write(parcel / "theorems" / "delta-implies-not-gamma.md",
          "---\nname: Delta implies not gamma\nkind: implication\nhypotheses: [delta]\nconclusion: ~gamma\n"
          "status: proved\n---\nToy.\n")
    res = S.check("toy-th", content=content, staging=staging, with_sources=False)
    assert res.promotable, (res.blocking, res.open_cells, res.elsewhere)
    assert res.staged_theorems == ["delta-implies-not-gamma"]
    assert not any("delta" in x for x in res.elsewhere), res.elsewhere
    assert any("staged theory" in x for x in res.info)
    # a problem in a staged theory record is not about the space
    write(parcel / "theorems" / "broken.md", "---\nname: Broken\nkind: nonsense\n---\nToy.\n")
    res = S.check("toy-th", content=content, staging=staging, with_sources=False)
    assert res.promotable and any("theory/P1/theorems/broken.md" in x for x in res.elsewhere), res.elsewhere
    (parcel / "theorems" / "broken.md").unlink()
    # `remaining` sees the staged theory too
    assert R._load_with_staged_theory(content, staging, tmp_path / "overlay").theorems["delta-implies-not-gamma"]
    # promotion is not refused, but warns that the row needs the staged theorem
    assert S.main(["toy-th", "--promote", "--no-sources", "--content", str(content),
                   "--staging", str(staging), "--wip", str(tmp_path / "wip")]) == 0
    out = capsys.readouterr().out
    assert "WARNING" in out and "delta-implies-not-gamma" in out and (content / "spaces" / "toy-th").is_dir()


def test_staged_operator_with_staged_transfers(content, tmp_path, capsys):
    """A staged operator (staging/theory/<parcel>/operators/) with staged transfer theorems: a staged
    space constructed with it is checked, its cells settled by the transfers, `remaining` derives its
    row, and promotion warns that the operator must reach content/ first."""
    staging = tmp_path / "staging" / "spaces"
    S.scaffold("toy-coned", "Toy coned", construction="toy-cone(s110)", content=content, staging=staging, wip=None)
    _write_description(staging / "toy-coned")
    res = S.check("toy-coned", content=content, staging=staging, with_sources=False)
    assert not res.promotable  # the operator is unknown so far
    parcel = tmp_path / "staging" / "theory" / "T1"
    write(parcel / "operators" / "toy-cone.md",
          "---\nname: Toy cone\narity: 1\nlean: \"ToyCone {arg1}\"\n---\nSynthetic toy operator.\n")
    for pid in ("alpha", "beta"):
        write(parcel / "theorems" / f"toy-cone-{pid}.md",
              f"---\nname: Toy cone {pid}\nkind: transfer\noperator: toy-cone\nrule: iff-all\nproperty: {pid}\n"
              "status: proved\n---\nToy.\n")
    write(parcel / "theorems" / "toy-cone-gamma.md",
          "---\nname: Toy cone gamma\nkind: transfer\noperator: toy-cone\nclauses:\n  - [result.gamma]\n"
          "status: proved\n---\nToy.\n")
    assert "toy-cone" in S.staged_theory(staging, content).operators
    res = S.check("toy-coned", content=content, staging=staging, with_sources=False)
    assert res.promotable, (res.blocking, res.open_cells, res.placeholders, res.elsewhere)
    assert not any("toy-cone" in x for x in res.elsewhere), res.elsewhere
    assert res.staged_operators == ["toy-cone"]
    assert set(res.staged_theorems) <= {"toy-cone-alpha", "toy-cone-beta", "toy-cone-gamma"}
    assert "toy-cone-gamma" in res.staged_theorems
    # `remaining` derives the row through the staged transfers
    c = R._load_with_staged_theory(content, staging, tmp_path / "overlay")
    assert "toy-cone" in c.operators
    load_staged_spaces(c, staging=staging)
    (rep,) = R.build_reports(c, R.SourceIndex.build(c, toy_sources()),
                             [R.content_target(c, "toy-coned", "staged", toy_sources())],
                             "claimed", R.DEFAULT_CONDITIONS)
    assert rep.construction == "toy-cone(s110)" and rep.settled == 3
    assert space_row(c, "toy-coned").values["gamma"] is True
    # an unexpected entry in a parcel names operators/ among the kinds it may hold
    write(parcel / "stray.md", "Toy.\n")
    assert any("operators/" in p for p in S.staged_theory(staging, content).problems)
    (parcel / "stray.md").unlink()
    # promotion is not refused, but warns that the operator is staged
    assert S.main(["toy-coned", "--promote", "--no-sources", "--content", str(content),
                   "--staging", str(staging), "--wip", str(tmp_path / "wip")]) == 0
    out = capsys.readouterr().out
    assert "WARNING" in out and "staged operator(s) toy-cone" in out
    assert (content / "spaces" / "toy-coned").is_dir()


def test_pibase_coverage(content):
    from topology_by_example.pibase_coverage import coverage

    pb = toy_sources().pibase
    c = load_content(content)
    sp = c.spaces["s011"]
    sp.cross_ids["pi-base"] = "S000001"
    c.properties["beta"].cross_ids["pi-base"] = "~P000001"
    sp.values["beta"].status = "lean"
    report = coverage(c, pb)
    assert len(report["claims"]) == len(pb.traits)
    assert report["totals"] == {"disagrees": 1, "missing-property": 1, "missing-space": 4}
    assert "P000003" in report["missing_properties"]
    assert "S000001" not in report["missing_spaces"]
    c.properties["beta"].cross_ids["pi-base"] = "P000001"
    expanded = coverage(c, pb, deduced=True)
    assert expanded["totals"]["matches"] == 1
    assert any(x["status"] == "unproved" and not x["asserted"] for x in expanded["claims"])
