"""Wedge an acyclic space with torsion with an infinite fundamental group example."""

from __future__ import annotations

import argparse
from pathlib import Path

import gen_finite_t0_doubles as doubles
import gen_finite_t0_extensions as extensions
import gen_finite_t0_graphs as graphs
import gen_finite_t0_wedges as wedges
from gen_finite_t0_wedges import Order, mask, projected, source_code

LEFT = 2048402624
# The label of a maximum in the right summand. In the left we use point 44.
SITES = {
    605037760: 14, 605562048: 53, 2752521408: 11, 2753045696: 32,
    1141908672: 171, 1142432960: 180, 3289916608: 176, 1410868416: 168,
    1678779584: 72, 1679303872: 72, 3826787520: 166, 2090345664: 73,
}
GROUPS = (tuple(SITES)[:4], tuple(SITES)[4:6], tuple(SITES)[6:8],
          tuple(SITES)[8:10], tuple(SITES)[10:])


def target(w: int) -> int:
    """The group coordinates and dimension at most one all become false."""
    assert not w & (1 << 25)
    return w & ~((31 << 22) | (1 << 12))


def emit(w: int, a: Order, b: Order) -> str:
    v = target(w)
    down, left, right = wedges.glue(a, b, (44, SITES[w]))
    d, t, steps = wedges.marks(down, left)
    n = f"w{v}"
    nl = projected.nat_list
    return projected.wrap(f"""
/-- The witness `reduced {v}`, with {len(down)} points. -/
def {n} : Code := ⟨{nl(down)}, by decide +kernel⟩

/-- The right summand before gluing. -/
def right{v} : Code := ⟨{nl(b)}, by decide +kernel⟩

theorem {n}_left : {n}.embedCheck base {nl(left)} {mask(left)} = true :=
  Code.embedCheck_of_packed (by decide +kernel)

theorem {n}_right : {n}.embedCheck right{v} {nl(right)} {mask(right)} = true :=
  Code.embedCheck_of_packed (by decide +kernel)

theorem {n}_checks : {n}.checksExceptSemiregular {v} = true := by
  decide +kernel

theorem {n}_rigid (ha : RigidSpace base.Space) (hb : RigidSpace right{v}.Space) :
    RigidSpace {n}.Space :=
  Code.rigid_of_marked {d} {t} {steps} ha hb {n}_left {n}_right
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

theorem row{v} (a : base.RealisesWord32 {LEFT})
    (h : right{v}.RealisesWord32 {w}) :
    {n}.RealisesWord32 {v} :=
  Code.realisesTorsionWedge ⟨{len(down)-1}, by decide⟩ a h
    {n}_left {n}_right (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) rfl rfl rfl rfl rfl rfl
    rfl rfl
    {n}_checks ({n}_rigid ((a 6).mpr rfl) ((h 6).mpr rfl)) (by decide +kernel)
    rfl rfl rfl rfl rfl rfl
""")


def previous_sources() -> dict[int, doubles.Source]:
    base = doubles.sources()
    for name in ("FastKlein", "FastHigman"):
        extra = doubles.sources(name)
        assert base.keys().isdisjoint(extra)
        base.update(extra)
    for i, group in enumerate(wedges.RIGHT):
        for w in group:
            v = wedges.target(w)
            assert v not in base
            n = base[wedges.LEFT].points + base[w].points - 1
            base[v] = doubles.Source(n, v, f"FastWedges{i}")
    for i, group in enumerate(extensions.GROUPS):
        for w in group:
            v = extensions.target(w)
            assert v not in base
            down, _, _ = extensions.extend(wedges.source_code(base[w]), extensions.PATHS[w])
            base[v] = doubles.Source(len(down), v, f"FastExtensions{i}")
    return base


def generate() -> dict[Path, str]:
    sources = previous_sources()
    a = source_code(sources[LEFT])
    files = {}
    for i, words in enumerate(GROUPS):
        name = f"FastTorsionWedges{i}"
        header = graphs.header(
            ["FastWedgeRow", "FastMarked"], f"Wedges with torsion, part {i + 1}",
            """The left summand has nonabelian fundamental group with torsion. The right
summand gives infinitude and determines homology. Degree masks distinguish the summands.""")
        header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_torsion_wedges.py")
        ns = "TopologyByExample.FinitePoset." + name
        body = [header, f"namespace {ns}\n\nset_option maxRecDepth 20000",
                projected.wrap(f"""
/-- The acyclic left summand. -/
def base : Code := ⟨{projected.nat_list(a)},
    by decide +kernel⟩
""")]
        body.extend(emit(w, a, source_code(sources[w])) for w in words)
        body.append(f"\nend {ns}\n")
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
