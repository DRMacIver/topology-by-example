"""Replay the W-space extension. See Study.md for the Lean inputs."""

from collections import Counter
from dataclasses import replace
import csv
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
PROPERTIES = (HERE / "properties.txt").read_text().split()
LEGACY = HERE / "w-space.json"
T1 = "110010000000100100000011"
PLAIN = "000011101000100100000011"
MASKED = "000011101001110100000011"


def project_check(old, gaps):
    """Check the starting point independently with the project at f4bc700."""
    from topology_by_example.content import load_content
    from topology_by_example.reconstruction import catalogue_rows
    from topology_by_example.sparse_studies import candidate_theory, word
    from topology_by_example.study_replay import replay

    content = load_content(study_manifests=False)
    assert not content.problems, content.problems[:5]
    base = content.slices["non-hausdorff-domain-theory"]
    assert tuple(base.ambient) == ("t0",)
    assert list(base.properties) + ["w-space"] == PROPERTIES
    trial = replace(
        base, properties=tuple(PROPERTIES),
        sparse=replace(base.sparse, witnesses_path=LEGACY),
    )
    theory, catalogue = candidate_theory(content), catalogue_rows(content)
    result = replay(content, trial, theory=theory, base_catalogue=catalogue)
    assert result.unconditional == frozenset(map(word, old))
    assert result.candidates == frozenset(map(word, set(old) | gaps))
    assert not result.conditional
    original = replay(content, base, theory=theory, base_catalogue=catalogue)
    assert original.candidates == original.unconditional
    assert len(original.candidates) == 1494
    assert frozenset(map(word, {w[:-1] for w in set(old) | gaps})) == original.candidates
    print("Project replay confirmed the 1,494 starting words and 1,700 extended witnesses.")


def scott_row(d, wf, sober, core, compact, lc, coherent, first, baire):
    """ScottGame.Study.scottRow in WAnchors/Study.lean."""
    return f"0000{d}{wf}{sober}0100{core}{compact}{lc}0{coherent}0000{first}0{baire}1"


def lattice(core):
    return scott_row(1, 1, 1, core, 1, core, 1, 0, 1)


def nonsober(k, b):
    return scott_row(1, 0, 0, 1, k, 1, 0, 0, b)


def classify(pattern, old):
    """Return status, Lean rule, recipe, source pattern and exclusion."""
    p = list(map(int, pattern))
    assert p[23] and not p[20]
    if pattern == T1:
        return "ZFC", "rows_t1", "rows-t1", "", ""
    assert p[8]
    if p[14]:
        return "impossible", "", "", "", "compact_open_exclusion"
    d, wf, sober, core, k, lc, coh, b = [p[i] for i in (4, 5, 6, 11, 12, 13, 15, 22)]
    assert pattern == scott_row(d, wf, sober, core, k, lc, coh, 0, b)
    if pattern == nonsober(k, b):
        return ("independent", "nonsober", f"nonsober({k},{b})", "", "ma_exclusion")
    src = scott_row(d, wf, sober, core, k, lc, coh, 1, b)
    assert src in old and (core or not lc)
    seed = MASKED if core else PLAIN
    assert seed == lattice(core)
    # Binary sum is coordinatewise conjunction by Realized.sum.
    assert int(src, 2) & int(seed, 2) == int(pattern, 2)
    assert src[:20] == pattern[:20] and src[21:] == pattern[21:]
    if core:
        return "independent", "core", f"sum({old[src]}, masked)", src, "ma_exclusion"
    return "ZFC", "noncore", f"sum({old[src]}, plain)", src, ""


def main():
    assert __debug__, "Use Python without -O"
    assert len(PROPERTIES) == 24 and PROPERTIES[-1] == "w-space"
    old = {w["pattern"]: w["recipe"] for w in json.loads(LEGACY.read_text())["witnesses"]}
    gaps = set((HERE / "w-space.gaps").read_text().splitlines())
    assert len(gaps) == 68 and len(old) == 1700 and not gaps.intersection(old)
    all_words = set(old) | gaps
    assert len({p[:-1] for p in all_words}) == 1494
    assert all(len(p) == 24 and set(p) <= set("01") for p in all_words)
    if "--project" in sys.argv:
        project_check(old, gaps)

    records = {p: classify(p, old) for p in sorted(gaps)}
    counts = Counter(r[0] for r in records.values())
    assert counts == {"ZFC": 25, "independent": 28, "impossible": 15}
    assert Counter(r[1] for r in records.values()) == {
        "rows_t1": 1, "noncore": 24, "": 15, "core": 24, "nonsober": 4,
    }
    fields = ["pattern", "status", "Lean_rule", "recipe", "old_word", "exclusion"]
    rows = [fields] + [[p, *r[:-1], r[-1] or "-"] for p, r in records.items()]
    table = HERE / "decisions.tsv"
    if "--write" in sys.argv:
        with table.open("w", newline="") as f:
            csv.writer(f, delimiter="\t", lineterminator="\n").writerows(rows)
    with table.open() as f:
        assert list(csv.reader(f, delimiter="\t")) == rows
    print("68 gaps checked. 25 ZFC witnesses, 28 independent, 15 impossible.")
    for name, pred in [
        ("all", lambda p: True),
        ("Scott", lambda p: p[8] == "1"),
        ("Scott dcpo", lambda p: p[8] == p[4] == "1"),
        ("locally compact Scott dcpo", lambda p: p[8] == p[4] == p[13] == "1"),
    ]:
        results = Counter(records[p][0] if p in gaps else "ZFC" for p in all_words if pred(p))
        print(name, dict(sorted(results.items())))


if __name__ == "__main__":
    main()
