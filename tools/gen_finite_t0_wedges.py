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
    name = re.search(rf"theorem row{source.word} : (w\d+)\.RealisesWord32", text)[1]
    return tuple(map(int, re.search(rf"def {name} : Code := ⟨\[([\d\s,]+)\]", text)[1].split(",")))


def glue(a: Order, b: Order) -> tuple[Order, list[int], list[int]]:
    """Identify a maximum of each order, placing it last in the linear extension."""
    def labels(order: Order, start: int) -> list[int]:
        x = next(i for i, u in enumerate(upper_sets(order)) if u == 1 << i)
        return [len(a) + len(b) - 2 if i == x else start + i - (i > x)
                for i in range(len(order))]

    left, right = labels(a, 0), labels(b, len(a) - 1)
    down = [0] * (len(a) + len(b) - 1)
    for embedding, order in ((left, a), (right, b)):
        for x, row in enumerate(order):
            down[embedding[x]] |= sum(1 << embedding[y] for y in bits(row))
    return tuple(down), left, right


def mask(labels: list[int]) -> int:
    return sum(1 << x for x in labels)


def emit(w: int, a: Order, b: Order) -> str:
    v = target(w)
    down, left, right = glue(a, b)
    n = f"w{v}"
    pos = projected.cert.Poset(down)
    tokens, accepted, _ = projected.cert.aut_certificate(pos, max_nodes=20000)
    assert list(map(tuple, accepted)) == [tuple(range(len(down)))]
    nl = projected.nat_list
    return projected.wrap(f"""
/-- The witness `reduced {v}`, with {len(down)} points. -/
def {n} : Code := ⟨{nl(down)}, by decide +kernel⟩

/-- The simply connected summand. -/
def right{v} : Code := ⟨{nl(b)}, by decide +kernel⟩

set_option linter.longDeclaration false in
{projected.problem_text(pos, strict=True, accepted=accepted, name=n + 'Aut')}
theorem {n}_matches : {n}Aut.Matches {n} = true := by decide +kernel

theorem {n}_run : {n}Aut.run {n}Aut.degreeState {nl(tokens)} = true := by
  decide +kernel

theorem {n}_rigid : RigidSpace {n}.Space :=
  Code.rigidSpace_of_orderRigid
    (MapSearch.Code.orderRigid_of_run {n}_matches {n}_run rfl (by decide +kernel))

theorem {n}_left : {n}.embedCheck FastHigman.w000 {nl(left)} {mask(left)} = true :=
  Code.embedCheck_of_packed (by decide +kernel)

theorem {n}_right : {n}.embedCheck right{v} {nl(right)} {mask(right)} = true :=
  Code.embedCheck_of_packed (by decide +kernel)

theorem {n}_cheap : {n}.cheapAgrees {v} = true := by decide +kernel

theorem row{v} (h : right{v}.RealisesWord32 {w}) :
    {n}.RealisesWord32 {v} :=
  Code.realisesWedge ⟨{len(down)-1}, by decide⟩ FastHigman.row2090345664 h
    {n}_left {n}_right (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) rfl rfl rfl
    {n}_cheap {n}_rigid (by decide +kernel)
    rfl rfl rfl rfl rfl rfl
""")


def generate() -> dict[Path, str]:
    sources = doubles.sources()
    left = source_code(doubles.sources("FastHigman")[LEFT])
    files = {}
    for i, words in enumerate(RIGHT):
        name = f"FastWedges{i}"
        header = graphs.header(
            ["FastWedgeRow", "FastHigman", "FastEmbed"],
            f"Rigid wedges with the Higman model, part {i + 1}",
            """Each certificate takes the verified row of the right summand as a hypothesis.
The combined table supplies that proof. The shared point is maximal in both orders.""")
        header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_wedges.py")
        ns = "TopologyByExample.FinitePoset." + name
        body = [header, f"namespace {ns}\n\nopen MapSearch\n\nset_option maxRecDepth 20000"]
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
