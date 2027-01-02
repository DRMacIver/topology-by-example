"""Check the Scott part of the convergence trial. See Study.md for the theorem inputs."""

from collections import Counter, defaultdict
import csv
from dataclasses import replace
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / "study3112"
PROPERTIES = (HERE / "properties.txt").read_text().split()
TRIAL = HERE / "recipes.json"
CUTS = "0000111010011111000000100000111"
SCOTT = PROPERTIES.index("scott")


def read_recipes(path):
    data = json.loads(path.read_text())["witnesses"]
    result = {e["pattern"]: e["recipe"] for e in data}
    assert len(data) == len(result)
    return result


def project_check(universe, signed, conditional):
    from topology_by_example.content import load_content
    from topology_by_example.reconstruction import catalogue_rows
    from topology_by_example.sparse_studies import candidate_theory, word
    from topology_by_example.study_replay import replay

    content = load_content(study_manifests=False)
    assert not content.problems, content.problems[:5]
    base = content.slices["non-hausdorff-domain-theory"]
    assert tuple(base.ambient) == ("t0",)
    assert list(base.properties) == PROPERTIES[:27]
    trial = replace(base, properties=tuple(PROPERTIES), sparse=replace(base.sparse, witnesses_path=TRIAL))
    result = replay(content, trial, theory=candidate_theory(content), base_catalogue=catalogue_rows(content))
    assert {w for w in result.candidates if w & (1 << SCOTT)} == set(map(word, universe))
    assert result.unconditional == frozenset(map(word, signed))
    assert result.conditional == frozenset(map(word, conditional))
    print("Project replay confirmed the Scott projection and 593 + 4 recipes.")


def rule(p, prior, decisions, signed):
    if p[27] == "1":
        assert p[28:] == "111"
        if p[:28] in prior:
            return "ZFC", "W", prior[p[:28]]
        row = decisions[p[:28]]
        return row["status"], "W", row["recipe"] or row["exclusion"]
    assert p[20] == "0"
    if p[25] == p[30] == "1":
        return "impossible", "first_of_tight", ""
    if p[11] == p[30] == "1" and p[28] == "0":
        return "impossible", "equivalent", ""
    if p[16] == p[30] == "1":
        return "impossible", "first_noetherian", ""
    if p[30] == "0":
        assert p[28:] == "000" and prior[p[:28]].endswith(", omega-one-succ-scott)")
        return "ZFC", "ordinal", prior[p[:28]]
    assert p[28:] == "111"
    if p[11] == "0":
        # Forgetting the Fréchet coordinate already gives a catalogue witness.
        q = p[:28] + "011"
        assert q in signed
        return "undecided", "outside core", q
    # Every property in the trial is a conjunction on a binary topological sum.
    sources = [q for q in prior if q[20] == "1" and int(CUTS, 2) & int(q + "111", 2) == int(p, 2)]
    if sources:
        q = min(sources, key=lambda s: (len(prior[s]), s))
        return "ZFC", "split", f"sum({prior[q]}, cuts)"
    assert p == f"000010001001{p[12]}100000000{p[22]}00000111"
    return "ZFC", "packets", f"packets(compact={p[12]}, baire={p[22]})"


def check_count(name, rows, zfc, independent, impossible, undecided=0):
    counts = Counter(rows.values())
    assert counts == Counter(ZFC=zfc, independent=independent, impossible=impossible, undecided=undecided), counts
    print(name, len(rows), dict(sorted(counts.items())))


def main():
    assert __debug__, "Use Python without -O"
    assert PROPERTIES[:28] == (PRIOR / "properties.txt").read_text().split()
    assert PROPERTIES[27:] == ["w-space", "frechet-urysohn", "sequential", "countable-tightness"]
    prior = read_recipes(PRIOR / "extended.json")
    with (PRIOR / "decisions.tsv").open() as f:
        decisions = {r["pattern"]: r for r in csv.DictReader(f, delimiter="\t")}
    signed = read_recipes(TRIAL)
    pending = (HERE / "pending.txt").read_text().split()
    assert len(signed) == 593 and len(pending) == 279 and pending == sorted(set(pending))
    assert not set(pending).intersection(signed)
    universe = set(signed).union(pending)
    assert all(len(p) == 31 and set(p) <= set("01") and p[SCOTT] == "1" for p in universe)
    assert {p[:28] for p in universe} == {q for q in set(prior).union(decisions) if q[SCOTT] == "1"}
    assert all(p[29] == p[30] and (p[27] == "0" or p[28:] == "111") for p in universe)
    # Check the remaining bits of both constructions against the projection.
    # Split.counterexample supplies the positive bits, the failure of W and of G.
    # first_noetherian plus countable tightness excludes the Noetherian bit.
    assert {p for p in universe if all(p[i] == "1" for i in (4, 6, 12, 14, 15, 28))
            and all(p[i] == "0" for i in (16, 25, 27))} == {CUTS}
    assert {p for p in universe if p[4] == p[13] == p[28] == "1" and p[6] == p[27] == "0"} == {
        f"000010001001{k}100000000{b}00000111" for k in "01" for b in "01"
    }
    conditional = {q + "111" for q, row in decisions.items() if row["Lean_rule"] == "PR3112"}
    assert len(conditional) == 4 and conditional <= set(pending)
    if "--project" in sys.argv:
        project_check(universe, signed, conditional)
    records = {p: rule(p, prior, decisions, signed) for p in pending}
    if "--details" in sys.argv:
        for p, record in records.items():
            print(p, *record, sep="\t")
    assert Counter(r[1] for r in records.values()) == {
        "W": 109, "first_of_tight": 52, "equivalent": 43, "first_noetherian": 3,
        "ordinal": 4, "split": 36, "packets": 4, "outside core": 28,
    }
    status = dict.fromkeys(signed, "ZFC") | {p: r[0] for p, r in records.items()}
    check_count("Scott", status, 673, 32, 139, 28)
    check_count("Core-compact Scott", {p: v for p, v in status.items() if p[11] == "1"}, 421, 32, 115)
    check_count("Locally compact Scott dcpo",
                {p: v for p, v in status.items() if p[4] == p[13] == "1"}, 113, 12, 46)
    restrictions = defaultdict(set)
    for p, v in status.items():
        restrictions[p[:28] + p[29:]].add(v)
    assert all("ZFC" in states or "undecided" not in states for states in restrictions.values())
    projected = {p: next(v for v in ("ZFC", "independent", "impossible") if v in states)
                 for p, states in restrictions.items()}
    check_count("Scott without the Fréchet coordinate", projected, 637, 32, 70)


if __name__ == "__main__":
    main()
