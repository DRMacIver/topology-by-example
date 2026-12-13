"""Generate rigid open wedges with the acyclic Higman block model."""

from __future__ import annotations

import argparse
from pathlib import Path
import re

import gen_finite_t0_doubles as doubles
import gen_finite_t0_graphs as graphs
import gen_finite_t0_witnesses as projected
from finite_poset_search import bits, upper_sets

# Simply connected, nonaspherical summands. Group by size so the three parts
# get similar amounts of work, with a large, medium and small example each.
RIGHT = (
    (1733309632, 1196438720, 3344446656),
    (1733829824, 1465398464, 1196958912),
    (3880793280, 3881317568, 3343922368),
)
LEFT = 2090345664
Order = tuple[int, ...]


def target(w: int) -> int:
    """Replace the four fundamental group bits and turn off dimension at most one."""
    assert w & (1 << 22) and not w & (1 << 23)
    return (w & ~(31 << 22 | 1 << 12)) | (1 << 26)


def source_code(source: doubles.Source) -> Order:
    text = (doubles.DIRECTORY / f"FiniteT0{source.namespace}.lean").read_text()
    pattern = rf"theorem row{source.word}(?: \(h : right\d+\.RealisesWord32 \d+\))? :\s+(w\d+)\.RealisesWord32"
    name = re.search(pattern, text)[1]
    return tuple(map(int, re.search(rf"def {name} : Code := ⟨\[([\d\s,]+)\]", text)[1].split(",")))


def glue(a: Order, b: Order, at: tuple[int, int] | None = None) -> tuple[Order, list[int], list[int]]:
    """Identify a maximum of each order, placing it last in the linear extension."""
    def labels(order: Order, start: int, side: int) -> list[int]:
        x = at[side] if at else next(i for i, u in enumerate(upper_sets(order)) if u == 1 << i)
        assert upper_sets(order)[x] == 1 << x
        return [len(a) + len(b) - 2 if i == x else start + i - (i > x)
                for i in range(len(order))]

    left, right = labels(a, 0, 0), labels(b, len(a) - 1, 1)
    down = [0] * (len(a) + len(b) - 1)
    for embedding, order in ((left, a), (right, b)):
        for x, row in enumerate(order):
            down[embedding[x]] |= sum(1 << embedding[y] for y in bits(row))
    return tuple(down), left, right


def mask(labels: list[int]) -> int:
    return sum(1 << x for x in labels)


def marks(down: Order, left: list[int]) -> tuple[int, int, int]:
    """Spread from a degree class on the left without crossing the shared point."""
    sep = 1 << (len(down) - 1)
    degrees = {}
    for i, r in enumerate(down):
        degrees[r.bit_count()] = degrees.get(r.bit_count(), 0) | (1 << i)
    t = down[-1].bit_count()
    assert degrees[t] == sep
    goal = mask(left) ^ sep
    choices = []
    for d, start in degrees.items():
        if start & ~goal:
            continue
        s = start
        for n in range(len(left)):
            if s == goal:
                choices.append((n, d))
                break
            prev = s
            for j, r in enumerate(down):
                if prev & (1 << j):
                    s |= r
                elif prev & r:
                    s |= 1 << j
            s &= ~sep
            if s == prev or s & ~goal:
                break
    n, d = min(choices)
    return d, t, n


# Choose the shared maximum to separate the summands by degree masks.
SITES = {
    3344446656: (65, 31), 1733829824: (65, 9), 1465398464: (65, 20),
    1196958912: (65, 16), 3880793280: (65, 6), 3881317568: (65, 16),
    3343922368: (65, 10),
}


def emit(w: int, a: Order, b: Order) -> str:
    v = target(w)
    down, left, right = glue(a, b, SITES.get(w))
    n = f"w{v}"
    try:
        d, t, steps = marks(down, left)
        first, second = "left", "right"
        ha, hb = "((FastHigman.row2090345664 6).mpr rfl)", "((h 6).mpr rfl)"
    except ValueError:
        d, t, steps = marks(down, right)
        first, second = "right", "left"
        ha, hb = "((h 6).mpr rfl)", "((FastHigman.row2090345664 6).mpr rfl)"
    nl = projected.nat_list
    return projected.wrap(f"""
/-- The witness `reduced {v}`, with {len(down)} points. -/
def {n} : Code := ⟨{nl(down)}, by decide +kernel⟩

/-- The simply connected summand. -/
def right{v} : Code := ⟨{nl(b)}, by decide +kernel⟩

theorem {n}_left : {n}.embedCheck FastHigman.w000 {nl(left)} {mask(left)} = true :=
  Code.embedCheck_of_packed (by decide +kernel)

theorem {n}_right : {n}.embedCheck right{v} {nl(right)} {mask(right)} = true :=
  Code.embedCheck_of_packed (by decide +kernel)

theorem {n}_checks : {n}.checksExceptSemiregular {v} = true := by
  decide +kernel

theorem {n}_rigid (h : right{v}.RealisesWord32 {w}) :
    RigidSpace {n}.Space :=
  Code.rigid_of_marked {d} {t} {steps}
    {ha} {hb}
    {n}_{first} {n}_{second} (by decide +kernel) (by decide +kernel) (by decide +kernel)

theorem row{v} (h : right{v}.RealisesWord32 {w}) :
    {n}.RealisesWord32 {v} :=
  Code.realisesWedge ⟨{len(down)-1}, by decide⟩ FastHigman.row2090345664 h
    {n}_left {n}_right (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) rfl rfl rfl
    rfl rfl
    {n}_checks ({n}_rigid h) (by decide +kernel)
    rfl rfl rfl rfl rfl rfl
""")


def generate() -> dict[Path, str]:
    sources = doubles.sources()
    left = source_code(doubles.sources("FastHigman")[LEFT])
    files = {}
    for i, words in enumerate(RIGHT):
        name = f"FastWedges{i}"
        header = graphs.header(
            ["FastWedgeRow", "FastHigman", "FastMarked"],
            f"Rigid wedges with the Higman model, part {i + 1}",
            """Each certificate takes the verified row of the right summand as a hypothesis.
The combined table supplies that proof. The shared point is maximal in both orders.""")
        header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_wedges.py")
        ns = "TopologyByExample.FinitePoset." + name
        body = [header, f"namespace {ns}\n\nset_option maxRecDepth 20000"]
        body.extend(emit(w, left, source_code(sources[w])) for w in words)
        body.append(f"end {ns}\n")
        files[doubles.DIRECTORY / f"FiniteT0{name}.lean"] = "\n".join(body)
    return files


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    for path, text in generate().items():
        if args.check:
            if path.read_text() != text:
                raise SystemExit(f"stale generated file {path}")
        else:
            path.write_text(text)


if __name__ == "__main__":
    main()
