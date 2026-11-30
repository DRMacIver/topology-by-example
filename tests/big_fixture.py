"""A synthetic content tree of the size the grid is heading for (about 230 spaces x 44 main
properties x 600 theorems), for timing ``content check``, ``content grid`` and the site build, and
for measuring the grid page. Toy data only: no book or π-Base data.

    uv run python tests/big_fixture.py OUT_DIR [--spaces 230] [--properties 44] [--theorems 600]

Structure: three properties ``p00``-``p02`` form a small study (no implications between them; basic
examples with exactly one of them false); the others are split into two chains, each property of a
chain implying the earlier ones, and every space has a hidden level on each chain (it has the
chain's first ``level`` properties). A space asserts only the boundary of each level (the last
property it has and the first it lacks); the implications derive the rest. Two-hypothesis
implications fill the theorem count. About an eighth of the spaces are disjoint sums of two others
(the sum's level is the smaller one), so transfer theorems are exercised too. Every theorem and
value is marked Lean-verified, with a toy declaration; the properties are grouped for the grid by
``property-groups.yaml``.
"""

from __future__ import annotations

import argparse
import random
from pathlib import Path


def _w(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def _forms(a: str) -> str:
    return (f"forms: {{adjective: {a}, predicate: is {a}, negation: is not {a}, plural: are {a}, "
            f"plural_negation: are not {a}}}\n")


def make_big_content(root: Path, spaces: int = 230, properties: int = 44, theorems: int = 600,
                     seed: int = 0) -> dict[str, int]:
    """Write the tree under ``root``; returns its counts."""
    rng = random.Random(seed)
    root = Path(root)
    props = [f"p{i:02d}" for i in range(properties)]
    study, rest = props[:3], props[3:]
    half = len(rest) // 2
    chains = [rest[:half], rest[half:]]
    for p in props:
        _w(root / "properties" / f"{p}.md", f"---\nname: Property {p}\n{_forms('prop-' + p)}lean: Toy{p.upper()} X\n"
           f"---\nA synthetic property.\n")
    _w(root / "operators" / "sum.md", "---\nname: Disjoint sum\narity: 2\nlean: \"{arg1} ⊕ {arg2}\"\n---\nToy sum.\n")
    n_thm = 0

    def theorem(tid: str, text: str) -> None:
        nonlocal n_thm
        _w(root / "theorems" / f"{tid}.md", text)
        n_thm += 1

    for p in props:
        theorem(f"sum-{p}", f"---\nname: Sum {p}\nkind: transfer\noperator: sum\nrule: iff-all\nproperty: {p}\n"
                f"status: lean\nlean: Toy.decl\n---\nToy.\n")
    # each chain property implies every earlier one
    imps = [(c[j], c[i]) for c in chains for j in range(len(c)) for i in range(j)]
    rng.shuffle(imps)
    for a, b in imps[: max(0, theorems - n_thm)]:
        theorem(f"{a}-implies-{b}", f"---\nname: {a} implies {b}\nkind: implication\nhypotheses: [{a}]\n"
                f"conclusion: {b}\nstatus: lean\nlean: Toy.decl\n---\nToy.\n")
    # complete the single-step chain whatever the count, so every cell is determined
    for c in chains:
        for j in range(1, len(c)):
            tid = f"{c[j]}-implies-{c[j - 1]}"
            if not (root / "theorems" / f"{tid}.md").exists():
                theorem(tid, f"---\nname: {c[j]} implies {c[j - 1]}\nkind: implication\nhypotheses: [{c[j]}]\n"
                        f"conclusion: {c[j - 1]}\nstatus: lean\nlean: Toy.decl\n---\nToy.\n")
    k = 0
    while n_thm < theorems:
        c0, c1 = chains
        i, j = rng.randrange(1, len(c0)), rng.randrange(len(c1))
        tid = f"two-{k}"
        k += 1
        theorem(tid, f"---\nname: Two {k}\nkind: implication\nhypotheses: [{c0[i]}, {c1[j]}]\n"
                f"conclusion: {c0[rng.randrange(i)]}\nstatus: lean\nlean: Toy.decl\n---\nToy.\n")
    # spaces: base ones with levels, then sums
    n_sums = spaces // 8
    n_base = spaces - n_sums
    levels: dict[str, tuple[int, int, str]] = {}
    study_rows = ["111", "011", "101", "110"]
    for s in range(n_base):
        sid = f"space-{s:03d}"
        lv = (rng.randrange(len(chains[0]) + 1), rng.randrange(len(chains[1]) + 1),
              study_rows[s] if s < 4 else rng.choice(study_rows + ["001", "000", "100"]))
        levels[sid] = lv
        _w(root / "spaces" / sid / "index.md",
           f"---\nname: Toy space {s:03d}\naliases: [synthetic space number {s}]\nconstruction: base\n"
           f"lean: {{type: Toy, module: Toy}}\nforms: {{subject: the toy space {s:03d}}}\n---\nA synthetic space.\n")
        vals: dict[str, bool] = dict(zip(study, (ch == "1" for ch in lv[2])))
        for c, level in zip(chains, lv[:2]):
            if level > 0:
                vals[c[level - 1]] = True
            if level < len(c):
                vals[c[level]] = False
        for p, v in vals.items():
            _w(root / "spaces" / sid / f"{p}.md",
               f"---\nvalue: {'true' if v else 'false'}\nstatus: lean\nlean: Toy.decl\n---\nToy value.\n")
    bases = sorted(levels)
    for s in range(n_sums):
        a, b = rng.sample(bases[4:], 2)
        _w(root / "spaces" / f"sum-{s:03d}" / "index.md",
           f"---\nname: Toy sum {s:03d}\nconstruction:\n  operator: sum\n  args: [{a}, {b}]\n"
           f"lean: {{type: Toy, module: Toy}}\n---\nA synthetic sum.\n")
    _w(root / "slices" / "toy.md",
       f"---\nname: Toy study\nproperties: [{', '.join(study)}]\nbase_spaces: [{', '.join(bases[:4])}]\n"
       f"top_space: {bases[0]}\n---\nA synthetic study.\n")
    groups = [("first-chain", "The first chain", chains[0]), ("second-chain", "The second chain", chains[1])]
    _w(root / "property-groups.yaml", "".join(
        f"- id: {g}\n  name: {name}\n  properties: [{', '.join(ps)}]\n" for g, name, ps in groups))
    _w(root / "home.md", "---\nfeatured: []\n---\nA synthetic site.\n")
    return {"spaces": spaces, "properties": properties, "theorems": n_thm}


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("out", type=Path)
    ap.add_argument("--spaces", type=int, default=230)
    ap.add_argument("--properties", type=int, default=44)
    ap.add_argument("--theorems", type=int, default=600)
    ap.add_argument("--seed", type=int, default=0)
    a = ap.parse_args()
    print(make_big_content(a.out, a.spaces, a.properties, a.theorems, a.seed))


if __name__ == "__main__":
    main()
