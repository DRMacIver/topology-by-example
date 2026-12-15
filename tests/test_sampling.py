"""Tests of random-row sampling (topology_by_example.sampling), on synthetic content written into
tmp_path (the same shape of toy content as tests/test_frontier.py)."""

import json
from itertools import combinations
from pathlib import Path

import pytest

from topology_by_example import frontier as F
from topology_by_example import sampling as S
from topology_by_example.content import load_content

pytest.importorskip("pycmsgen")


# ---------------------------------------------------------------------------
# A toy content builder


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def prop(root: Path, pid: str) -> None:
    write(root / "properties" / f"{pid}.md",
          f"---\nname: {pid.title()}\nrole: main\nlean: \"Toy{pid.title()} X\"\n"
          f"forms: {{adjective: {pid}, predicate: is {pid}, negation: is not {pid}, plural: are {pid}, "
          f"plural_negation: are not {pid}}}\n---\nToy property {pid}.\n")


def space(root: Path, sid: str, values: dict) -> None:
    write(root / "spaces" / sid / "index.md", f"---\nname: {sid}\nconstruction: base\nlean: null\n---\nToy.\n")
    for pid, v in values.items():
        if v == "unknown":
            write(root / "spaces" / sid / f"{pid}.md", "---\nvalue: unknown\n---\nOpen.\n")
        else:
            write(root / "spaces" / sid / f"{pid}.md",
                  f"---\nvalue: {'true' if v else 'false'}\nstatus: proved\n---\nToy value.\n")


def implication(root: Path, tid: str, hyps: str, concl: str) -> None:
    write(root / "theorems" / f"{tid}.md",
          f"---\nname: {tid}\nkind: implication\nhypotheses: [{hyps}]\nconclusion: {concl}\n"
          "status: proved\n---\nToy.\n")


def operator(root: Path, oid: str, arity: int = 2) -> None:
    write(root / "operators" / f"{oid}.md", f"---\nname: {oid}\narity: {arity}\nlean: null\n---\nToy operator.\n")


def transfer(root: Path, oid: str, pid: str, rule: str = "iff-all") -> None:
    write(root / "theorems" / f"{oid}-{pid}.md",
          f"---\nname: {oid} {pid}\nkind: transfer\noperator: {oid}\nrule: {rule}\nproperty: {pid}\n"
          "status: proved\n---\nToy.\n")


def problem(root: Path, pid: str, combination: str) -> None:
    write(root / "problems" / f"{pid}.md",
          f"---\nname: {pid}\norigin: literature\nstatus: open\ncombinations:\n  - [{combination}]\n---\nToy.\n")


def setup(root: Path, ledger=(), closure="none", partners=(), depth=1) -> S.Setup:
    c = load_content(root)
    w = S.build_witnesses(c, closure, depth, partners, cache_dir=None, min_status="proved")
    return S.Setup(c, ledger, w, min_status="proved")


def combo(*lits: str) -> frozenset:
    return frozenset(S.parse_literal(x) for x in lits)


def minimal(st: S.Setup, row: dict, max_size: int = 3) -> set[frozenset]:
    return {frozenset(m) for m in st.minimal_unwitnessed(row, max_size)[1]}


def three_property_content(root: Path) -> Path:
    """a, b, c; a => b; spaces realising a few rows."""
    for p in ("a", "b", "c"):
        prop(root, p)
    implication(root, "a-implies-b", "a", "b")
    space(root, "x", {"a": True, "b": True, "c": True})
    space(root, "y", {"a": False, "b": False, "c": False})
    space(root, "z", {"a": False, "b": True, "c": False})
    return root


# ---------------------------------------------------------------------------
# Sampling and the minimal combinations


def test_samples_are_models_of_the_clauses(tmp_path):
    three_property_content(tmp_path)
    problem(tmp_path, "open-one", "~a, b, c")
    st = setup(tmp_path)
    assert st.props == ["a", "b", "c"]
    seen = set()
    for seed in range(40):
        row = st.sample(seed)
        assert not (row["a"] and not row["b"])  # the theorem
        assert not (not row["a"] and row["b"] and row["c"])  # the open problem's combination
        seen.add(tuple(sorted(row.items())))
    assert len(seen) >= 2  # it does sample, not return one model
    # same seed, same row
    assert st.sample(7) == st.sample(7)


def test_planted_unwitnessed_pair_found_witnessed_not(tmp_path):
    three_property_content(tmp_path)
    st = setup(tmp_path)
    # a, not c: no space has it (x has c, y and z lack a); every single literal is witnessed
    got = minimal(st, {"a": True, "b": True, "c": False})
    assert combo("a", "~c") in got
    assert combo("b", "~c") not in got  # z witnesses it
    assert combo("a", "b") not in got  # x witnesses it
    for m in got:  # minimality: the combination is unwitnessed, every proper part is witnessed
        assert not st.witnessed(m)
        assert all(st.witnessed(set(m) - {l}) for l in m)
    wit, _ = st.minimal_unwitnessed({"a": True, "b": True, "c": True})
    assert wit  # x is that row


def test_minimal_triples_match_brute_force(tmp_path):
    for p in ("a", "b", "c", "d"):
        prop(tmp_path, p)
    rows = [(1, 1, 0, 0), (1, 0, 1, 0), (0, 1, 1, 0), (0, 0, 0, 1), (1, 1, 0, 1), (0, 0, 0, 0)]
    for k, r in enumerate(rows):
        space(tmp_path, f"s{k}", dict(zip("abcd", map(bool, r))))
    st = setup(tmp_path)
    row = {"a": True, "b": True, "c": True, "d": False}
    lits = list(row.items())
    expect = set()
    for k in (1, 2, 3):
        for m in combinations(lits, k):
            if not st.witnessed(m) and all(st.witnessed(set(m) - {l}) for l in m):
                expect.add(frozenset(m))
    assert minimal(st, row) == expect
    assert combo("a", "b", "c") in expect


def test_closure_witness_suppresses_a_combination(tmp_path):
    """"not a, not b" is witnessed only by a product with the partner y (iff-all transfer)."""
    for p in ("a", "b"):
        prop(tmp_path, p)
    space(tmp_path, "x", {"a": True, "b": False})
    space(tmp_path, "y", {"a": False, "b": True})
    operator(tmp_path, "product")
    for p in ("a", "b"):
        transfer(tmp_path, "product", p)
    row = {"a": False, "b": False}
    flat = setup(tmp_path)
    assert combo("~a", "~b") in minimal(flat, row)
    closed = setup(tmp_path, closure="partners", partners=("y",))
    assert closed.con and {op for _e, op, _d, _b in closed.con} == {"product"}
    assert closed.witnessed(combo("~a", "~b"))
    assert combo("~a", "~b") not in minimal(closed, row)
    assert closed.classify(list(combo("~a", "~b"))) == "witnessed"
    # the full closure of the frontier module agrees
    full = setup(tmp_path, closure="full", depth=2)
    assert full.witnessed(combo("~a", "~b"))


def test_transfer_gap_reported(tmp_path):
    """A product transfers a but nothing is recorded about b: product(x, y) has a false and b
    unknown, so for "not a, not b" it is a transfer gap of (product, b)."""
    for p in ("a", "b"):
        prop(tmp_path, p)
    space(tmp_path, "x", {"a": True, "b": False})
    space(tmp_path, "y", {"a": False, "b": True})
    operator(tmp_path, "product")
    transfer(tmp_path, "product", "a")
    st = setup(tmp_path, closure="partners", partners=("y",))
    d = st.describe(sorted(combo("~a", "~b")))
    assert any(t["operator"] == "product" and t["unknown"] == "b" for t in d["transfer"])
    r = S.run_sample(st, 30, 1)
    assert any(frozenset(map(tuple, x["literals"])) == combo("~a", "~b") for x in r["combinations"])
    assert ("product", "b") in {(t["operator"], t["property"]) for t in r["transfer_gaps"]}


def test_gaps_and_strata(tmp_path):
    three_property_content(tmp_path)
    space(tmp_path, "u", {"a": True, "b": True, "c": "unknown"})
    st = setup(tmp_path)
    d = st.describe(sorted(combo("a", "~c")))
    assert d["gap_spaces"] >= 1 and any(g["unknown"] == "c" and "u" in g["spaces"] for g in d["gaps"])
    assert d["gap_ratio"] > 0
    r = S.run_sample(st, 20, 3, gap_ratio=0.0)
    for x in r["combinations"]:
        assert x["stratum"] == ("theorem" if x["gap_ratio"] == 0 else "data-gap")
    assert any(frozenset(map(tuple, x["literals"])) == combo("a", "~c") for x in r["combinations"])
    assert ("u", "c", False) in {(c["space"], g["property"], c["value"]) for g in r["data_gaps"] for c in g["cells"]}


# ---------------------------------------------------------------------------
# The ledger


def entry(kind, eid, lits, zfc=True, verdict=None):
    return {"kind": kind, "id": eid, "literals": lits, "zfc": zfc,
            "verdict": verdict or {"theorem": "impossible", "space": "space", "open": "open"}[kind]}


def test_ledger_theorem_space_open_effects(tmp_path):
    three_property_content(tmp_path)
    base = setup(tmp_path)
    assert base.classify(list(combo("a", "~c"))) == "unresolved"
    assert base.classify(list(combo("a", "~b"))) == "impossible"
    # a ledger theorem refutes it
    th = setup(tmp_path, [entry("theorem", "t", {"a": True, "c": False})])
    assert th.classify(list(combo("a", "~c"))) == "impossible"
    assert all(not (r["a"] and not r["c"]) for r in (th.sample(s) for s in range(20)))
    # a ledger space witnesses it
    sp = setup(tmp_path, [entry("space", "s", {"a": True, "b": True, "c": False})])
    assert sp.classify(list(combo("a", "~c"))) == "witnessed"
    assert combo("a", "~c") not in minimal(sp, {"a": True, "b": True, "c": False})
    assert "ledger:s" in sp.rec_names
    # an open entry excludes it: not sampled, classified as excluded
    op = setup(tmp_path, [entry("open", "o", {"a": True, "c": False})])
    assert op.classify(list(combo("a", "~c"))) == "excluded"
    assert all(not (r["a"] and not r["c"]) for r in (op.sample(s) for s in range(20)))


def test_non_zfc_entries_are_excluded_clauses(tmp_path):
    three_property_content(tmp_path)
    for kind, lits in (("space", {"a": True, "b": True, "c": False}), ("theorem", {"a": True, "c": False})):
        e = entry(kind, "n", lits, zfc=False)
        assert S.ledger_effect(e) == "excluded"
        st = setup(tmp_path, [e])
        assert "ledger:n" not in st.rec_names
        assert st.classify(list(combo("a", "~c"))) == "excluded"
        assert all(not (r["a"] and not r["c"]) for r in (st.sample(s) for s in range(20)))


def test_unknown_ledger_properties_are_skipped(tmp_path):
    three_property_content(tmp_path)
    st = setup(tmp_path, [entry("theorem", "t", {"a": True, "nonsense": False})])
    assert st.skipped and st.classify(list(combo("a", "~c"))) == "unresolved"


def test_ingest_and_prune(tmp_path):
    ledger = tmp_path / "ledger.jsonl"
    res = tmp_path / "C001.md"
    claims = [
        {"literals": {"a": True, "c": False}, "verdict": "impossible", "statement": "a implies c"},
        {"literals": {"a": True, "b": True, "c": False}, "verdict": "space", "statement": "a space"},
        {"literals": {"b": True, "c": False}, "verdict": "space", "statement": "needs CH"},
        {"literals": {"a": False, "c": True}, "verdict": "independent", "statement": "independent"},
        {"literals": {"a": True}, "verdict": "impossible", "statement": "rejected"},
        {"literals": {"b": False}, "verdict": "open", "statement": "open"},
    ]
    write(res, "Proofs.\n\n```json\n" + json.dumps(claims) + "\n```\n")
    checks = [{"index": 0, "verdict": "confirmed", "zfc": True}, {"index": 1, "verdict": "repaired", "zfc": True},
              {"index": 2, "verdict": "confirmed", "zfc": False}, {"index": 3, "verdict": "confirmed"},
              {"index": 4, "verdict": "rejected"}, {"index": 5, "verdict": "confirmed", "zfc": True}]
    write(res.with_suffix(".check.md"), "Report.\n```json\n" + json.dumps(checks) + "\n```\n")
    added, msgs = S.ingest(res, ledger, skip=[5], properties={"a", "b", "c"})
    assert [e["id"] for e in added] == ["C001#0", "C001#1", "C001#2", "C001#3"]
    by = {e["id"]: e for e in S.load_ledger(ledger)}
    assert by["C001#0"]["kind"] == "theorem" and by["C001#0"]["zfc"] is True
    assert by["C001#2"]["kind"] == "space" and by["C001#2"]["zfc"] is False
    assert S.ledger_effect(by["C001#2"]) == "excluded"
    assert by["C001#3"]["kind"] == "open" and by["C001#3"]["zfc"] is False
    assert any("rejected" in m for m in msgs) and any("skipped by hand" in m for m in msgs)
    # ingesting again adds nothing
    again, _ = S.ingest(res, ledger, properties={"a", "b", "c"})
    assert [e["id"] for e in again] == ["C001#5"]
    # prune: the open entry (not b) is not settled; add one a ledger space settles
    with ledger.open("a") as f:
        f.write(json.dumps(entry("open", "o2", {"a": True, "b": True})) + "\n")
    keep, msgs = S.prune(ledger)
    ids = {e["id"] for e in keep}
    assert "o2" not in ids and "C001#5" in ids and "C001#3" in ids


def test_prune_with_content(tmp_path):
    three_property_content(tmp_path)
    ledger = tmp_path / "ledger.jsonl"
    S.write_ledger(ledger, [entry("open", "w", {"a": True, "c": True}), entry("open", "i", {"a": True, "b": False}),
                            entry("open", "u", {"a": True, "c": False})])
    keep, _ = S.prune(ledger, setup(tmp_path))
    assert [e["id"] for e in keep] == ["u"]


# ---------------------------------------------------------------------------
# Reports, clusters, briefs, progress


def test_clusters_group_by_shared_pair():
    combos = [
        [("a", True), ("b", True), ("c", True)],
        [("a", True), ("b", True), ("d", False)],
        [("a", True), ("b", True), ("e", True)],
        [("x", True), ("y", True), ("c", True)],
        [("x", True), ("y", True), ("d", True)],
        [("u", True), ("v", True)],
    ]
    cl = S.clusters(combos)
    assert [x["members"] for x in cl] == [[0, 1, 2], [3, 4], [5]]
    assert cl[0]["shared"] == [["a", True], ["b", True]]
    assert cl[0]["thirds"] == [[["c", True]], [["d", False]], [["e", True]]]


def test_report_briefs_and_progress(tmp_path):
    content = tmp_path / "content"
    three_property_content(content)
    st = setup(content)
    r = S.run_sample(st, 10, 2)
    out = tmp_path / "out"
    S.write_report(r, out)
    saved = json.loads((out / "report.json").read_text())
    assert saved["n"] == 10 and len(saved["rows"]) == 10
    assert (out / "report.md").read_text().startswith("# Sampled rows: 10")
    assert any(frozenset(map(tuple, x["literals"])) == combo("a", "~c") for x in saved["combinations"])
    briefs = S.briefs(out, tmp_path / "briefs", top=5, ledger=tmp_path / "ledger.jsonl")
    names = {p.name for p in briefs}
    assert "CHECK.md" in names and "C001.md" in names
    text = (tmp_path / "briefs" / "C001.md").read_text()
    assert "citation is **not accepted**" in text and "beyond ZFC" in text and "Never call a result new" in text
    assert "sampling query" in text
    # progress: like for like against the current setup
    before = S.progress(st, saved)
    assert sum(sum(v.values()) for v in before.values()) == len(saved["combinations"])
    assert all(set(v) <= {"unresolved"} for v in before.values())
    space(content, "w", {"a": True, "b": True, "c": False})
    after = S.progress(setup(content, [entry("open", "o", {"b": True, "c": False})]), saved)
    flat = {k: sum(v.get(k, 0) for v in after.values()) for k in ("witnessed", "impossible", "excluded", "unresolved")}
    assert flat["witnessed"] >= 1


def test_progress_classification(tmp_path):
    three_property_content(tmp_path)
    space(tmp_path, "w", {"a": False, "b": True, "c": True})
    st = setup(tmp_path, [entry("theorem", "t", {"b": False, "c": True}), entry("open", "o", {"a": True, "c": False})])
    report = {"combinations": [
        {"literals": [["a", False], ["c", True]], "size": 2, "stratum": "theorem"},
        {"literals": [["a", True], ["b", False]], "size": 2, "stratum": "theorem"},
        {"literals": [["b", False], ["c", True]], "size": 2, "stratum": "theorem"},
        {"literals": [["a", True], ["c", False]], "size": 2, "stratum": "data-gap"},
    ]}
    res = S.progress(st, report)
    assert res == {"theorem size 2": {"witnessed": 1, "impossible": 2}, "data-gap size 2": {"excluded": 1}}


def test_theory_agrees_with_frontier(tmp_path):
    three_property_content(tmp_path)
    implication(tmp_path, "b-c", "b, ~c", "~a")
    c = load_content(tmp_path)
    th = F.Theory(c, "proved")
    st = S.Setup(c, (), S.build_witnesses(c, "none", cache_dir=None, min_status="proved"), min_status="proved")
    lits = [(p, v) for p in ("a", "b", "c") for v in (True, False)]
    for k in (1, 2, 3):
        for m in combinations(lits, k):
            if len({p for p, _ in m}) < k:
                continue
            assert th.consistent(m) == (st.classify(m) != "impossible") or st.witnessed(m)


def test_witness_cache(tmp_path):
    three_property_content(tmp_path / "content")
    c = load_content(tmp_path / "content")
    cache = tmp_path / "cache"
    w1 = S.build_witnesses(c, "none", cache_dir=cache, min_status="proved")
    assert not w1.stats["cached"] and len(list(cache.glob("*.pickle"))) == 1
    w2 = S.build_witnesses(c, "none", cache_dir=cache, min_status="proved")
    assert w2.stats["cached"] and w2.recorded == w1.recorded
    space(tmp_path / "content", "new", {"a": True, "b": True, "c": False})
    w3 = S.build_witnesses(load_content(tmp_path / "content"), "none", cache_dir=cache, min_status="proved")
    assert not w3.stats["cached"] and len(w3.recorded) == len(w1.recorded) + 1


def test_cli_query_and_sample(tmp_path, capsys):
    three_property_content(tmp_path / "content")
    args = ["--content", str(tmp_path / "content"), "--closure", "none", "--status", "proved",
            "--cache-dir", str(tmp_path / "cache"), "--ledger", str(tmp_path / "ledger.jsonl")]
    assert S.main(["query", "a", "not-c", *args]) == 0
    out = capsys.readouterr().out
    assert "consistent with the recorded theorems" in out and "not c" in out
    assert S.main(["sample", "-n", "3", "--seed", "1", "-o", str(tmp_path / "rep"), *args]) == 0
    assert (tmp_path / "rep" / "report.json").exists()
    assert S.main(["progress", str(tmp_path / "rep"), *args]) == 0
    assert "unresolved" in capsys.readouterr().out
