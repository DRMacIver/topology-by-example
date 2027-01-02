"""Check the W trial with the four extra coordinates of PR 3112."""

from collections import Counter
import csv
from dataclasses import replace
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / "study"
sys.path.insert(0, str(PRIOR))
from check import T1, classify, nonsober, scott_row  # noqa: E402

PROPERTIES = (HERE / "properties.txt").read_text().split()
TRIAL = HERE / "extended.json"
SPEC = "000011100001111110000011"


def read_recipes(path):
    data = json.loads(path.read_text())["witnesses"]
    result = {e["pattern"]: e["recipe"] for e in data}
    assert len(data) == len(result)
    return result


def old_word(p):
    return p[:23] + p[27:]


def twins(k, c):
    recipe = "luzin-tagged-products"
    if not c:
        recipe = f"sum({recipe}, rooted-fork)"
    return f"open-extension({recipe})" if k else recipe


def rule(p, prior, signed):
    w, v = old_word(p), p[23:27]
    d, f, s, core, k, lc, c, first, b = (int(p[i]) for i in (4, 5, 6, 11, 12, 13, 15, 20, 22))
    assert p[-1] == "1"
    if first:
        assert w == scott_row(1, 1, 1, 1, k, 1, c, 1, 1) and v == "0000"
        return "independent", "PR3112", twins(k, c), "", "countable_predecessors"
    if v[2] == "1":
        assert v == "0010"
        return "impossible", "", "", "", "game_exclusion"
    assert v == "0000"
    if w == SPEC:
        assert prior[w] == "spec-reals"
        return "ZFC", "transfer_all", prior[w], w, ""
    kind, name, recipe, src, exc = classify(w, prior)
    if kind == "impossible":
        return kind, "", "", "", "compact_exclusion"
    if w == T1:
        return kind, "transfer_all/rows_t1", recipe, "", exc
    if w == nonsober(k, b):
        return kind, "extended_nonsober_iff", recipe, "", exc
    assert src == scott_row(d, f, s, core, k, lc, c, 1, b)
    # Use one of the 2,174 witnesses in this trial. Forget Q,M,G,P first.
    src28 = min((x for x in signed if old_word(x) == src), key=lambda x: (len(signed[x]), x))
    ls = "masked" if core else "plain"
    name = "extended_core_iff" if core else "transfer_all/noncore"
    return kind, name, f"sum({signed[src28]}, {ls})", src28, exc


def project_check(universe, signed, records, admissible, zfc):
    from topology_by_example.content import load_content
    from topology_by_example.reconstruction import catalogue_rows
    from topology_by_example.sparse_studies import candidate_theory, word, recipe_pattern
    from topology_by_example.study_replay import replay

    content = load_content(study_manifests=False)
    assert not content.problems, content.problems[:5]
    base = content.slices["non-hausdorff-domain-theory"]
    assert tuple(base.ambient) == ("t0",)
    assert list(base.properties) + ["w-space"] == PROPERTIES
    opts = dict(theory=candidate_theory(content), base_catalogue=catalogue_rows(content))
    trial = replace(base, properties=tuple(PROPERTIES), sparse=replace(base.sparse, witnesses_path=TRIAL))
    result = replay(content, trial, **opts)
    assert result.unconditional == frozenset(map(word, signed))
    assert result.candidates == frozenset(map(word, universe))
    given = {r[2]: p for p, r in records.items() if r[1] == "PR3112"}
    assert result.conditional == frozenset(map(word, given.values()))
    for e in base.sparse.conditional_recipes:
        key, _ = recipe_pattern(content, trial.properties, e.recipe, e.axioms, trial.ambient)
        assert key == word(given[e.recipe])
    assert len(result.missing) == 121
    old = tuple(PROPERTIES[:23] + ["w-space"])
    assert recipe_pattern(content, old, "spec-reals", ambient=base.ambient)[0] == word(SPEC)
    orig = replay(content, base, **opts)
    assert frozenset(word(p[:-1]) for p in admissible) == orig.candidates
    assert frozenset(word(p[:-1]) for p in zfc) == orig.unconditional
    assert frozenset(word(p[:-1]) for p in given.values()) == orig.conditional
    print("Project replay checked the 27-bit projection and 2,174 + 4 trial recipes.")


def main():
    assert __debug__, "Use Python without -O"
    assert len(PROPERTIES) == 28 and PROPERTIES[-1] == "w-space"
    assert PROPERTIES[:23] + PROPERTIES[27:] == (PRIOR / "properties.txt").read_text().split()
    prior = read_recipes(PRIOR / "w-space.json")
    gaps = (PRIOR / "w-space.gaps").read_text().split()
    old = {p: classify(p, prior)[0] for p in gaps} | dict.fromkeys(prior, "ZFC")
    signed = read_recipes(TRIAL)
    pending = set((HERE / "pending.txt").read_text().split())
    assert len(signed) == 2174 and len(pending) == 125 and not pending.intersection(signed)
    universe = set(signed) | pending
    assert all(len(p) == 28 and set(p) <= set("01") for p in universe)
    assert {old_word(p) for p in universe} == set(old)
    records = {p: rule(p, prior, signed) for p in sorted(pending)}
    assert Counter(r[1] or r[4] for r in records.values()) == {
        "game_exclusion": 52, "compact_exclusion": 15, "transfer_all/rows_t1": 1,
        "transfer_all/noncore": 24, "transfer_all": 1, "extended_core_iff": 24,
        "extended_nonsober_iff": 4, "PR3112": 4,
    }
    status = {p: r[0] for p, r in records.items()} | dict.fromkeys(signed, "ZFC")
    assert Counter(status.values()) == {"ZFC": 2200, "independent": 32, "impossible": 67}
    admissible = {p for p in universe if status[p] != "impossible"}
    zfc = {p for p in universe if status[p] == "ZFC"}
    assert {old_word(p) for p in admissible} == {p for p in old if old[p] != "impossible"}
    assert {old_word(p) for p in zfc} == {p for p in old if old[p] == "ZFC"}
    assert {old_word(p) for p in admissible-zfc if p[20]=="0"} == {p for p in old if old[p]=="independent"}
    assert len({p[:-1] for p in admissible}) == 1973
    assert len({p[:-1] for p in zfc}) == 1969
    if "--project" in sys.argv:
        project_check(universe, signed, records, admissible, zfc)
    fields = ["pattern", "status", "Lean_rule", "recipe", "source", "exclusion"]
    rows = [fields] + [[p, *r[:-1], r[-1] or "-"] for p, r in records.items()]
    table = HERE / "decisions.tsv"
    if "--write" in sys.argv:
        with table.open("w", newline="") as f:
            csv.writer(f, delimiter="\t", lineterminator="\n").writerows(rows)
    with table.open() as f:
        assert list(csv.reader(f, delimiter="\t")) == rows
    for name, pred in [
        ("all", lambda p: True),
        ("Scott", lambda p: p[8] == "1"),
        ("Scott dcpo", lambda p: p[8] == p[4] == "1"),
        ("locally compact Scott dcpo", lambda p: p[8] == p[4] == p[13] == "1"),
    ]:
        print(name, dict(sorted(Counter(status[p] for p in universe if pred(p)).items())))
    print("Q M G P W and count in ZFC", sorted(Counter(p[23:] for p in zfc).items()))
    print("Admissible rows extending each of 1,973 words",
          sorted(Counter(Counter(p[:-1] for p in admissible).values()).items()))


if __name__ == "__main__":
    main()
