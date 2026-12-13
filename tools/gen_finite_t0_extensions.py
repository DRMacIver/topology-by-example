"""Rigidify connected witnesses with maximal points and short pendant paths."""

from __future__ import annotations

import argparse
from pathlib import Path

import gen_finite_t0_doubles as doubles
import gen_finite_t0_graphs as graphs
import gen_finite_t0_witnesses as projected
from finite_poset_search import upper_sets
from gen_finite_t0_wedges import Order, mask, source_code

# Indices in the current order at each step. Each path adds a new minimum
# at the front and a new maximum at the end of the linear extension.
PATHS = {
    68691072: (27, 30, 51),
    2149065856: (18, 26),
    2753044672: (11, 13),
    3344441536: (5, 18),
    2182619136: (42, 45, 44, 49, 51, 51, 80, 83, 82, 93, 96, 135, 138, 141, 145, 149),
}
GROUPS = (tuple(PATHS)[:4], tuple(PATHS)[4:])


def target(w: int) -> int:
    """Turn on rigidity, abelian automorphism group, semiregularity and HFPP."""
    return w | 192 | 1024 | (1 << 20)


def extend(a: Order, path: tuple[int, ...]) -> tuple[Order, list[tuple[int, int]], list[int]]:
    up = upper_sets(a)
    maxima = sum(u for u in up if u.bit_count() == 1)
    sites = [i for i, u in enumerate(up)
             if any(not u & maxima & ~v and not (v >> i) & 1 for v in up)]
    d = a + tuple(a[j] | (1 << (len(a) + i)) for i, j in enumerate(sites))
    offset = len(path)
    steps = [(len(a) + i + offset, j + offset) for i, j in enumerate(sites)]
    for i in path:
        assert upper_sets(d)[i] == 1 << i
        offset -= 1
        d = (1,) + tuple((x << 1) | ((x >> i) & 1) for x in d) + (1 | (2 << len(d)),)
        # Delete the leaf before its support. Earlier steps are shifted by
        # the number of minima that still have to be prepended.
        steps.extend([(offset, i + 1 + offset), (len(d) - 1 + offset, offset)])
    return d, steps[::-1], [i + len(path) for i in range(len(a))]


def emit(w: int, a: Order) -> str:
    v = target(w)
    down, steps, emb = extend(a, PATHS[w])
    n = f"w{v}"
    pos = projected.cert.Poset(down)
    tokens, accepted, _ = projected.cert.aut_certificate(pos, max_nodes=20000)
    assert list(map(tuple, accepted)) == [tuple(range(len(down)))]
    nl = projected.nat_list
    return projected.wrap(f"""
/-- The witness `reduced {v}`, with {len(down)} points. -/
def {n} : Code := ⟨{nl(down)}, by decide +kernel⟩

/-- The original order inside the extension. -/
def right{v} : Code := ⟨{nl(a)}, by decide +kernel⟩

set_option linter.longDeclaration false in
{projected.problem_text(pos, strict=True, accepted=accepted, name=n + 'Aut')}
theorem {n}_matches : {n}Aut.Matches {n} = true := by decide +kernel

theorem {n}_run : {n}Aut.run {n}Aut.degreeState {nl(tokens)} = true := by
  decide +kernel

theorem {n}_rigid : RigidSpace {n}.Space :=
  Code.rigidSpace_of_orderRigid
    (MapSearch.Code.orderRigid_of_run {n}_matches {n}_run rfl (by decide +kernel))

theorem {n}_embed : {n}.embedCheck right{v} {nl(emb)} {mask(emb)} = true :=
  Code.embedCheck_of_packed (by decide +kernel)

theorem {n}_ups : {n}.upsOK {nl(upper_sets(down))} = true := by decide +kernel

theorem {n}_cheap : {n}.cheapAgrees {v} = true := by decide +kernel

theorem row{v} (h : right{v}.RealisesWord32 {w}) :
    {n}.RealisesWord32 {v} :=
  Code.realisesExtension (l := {projected.pair_list(steps)})
    ⟨0, by decide⟩ h {n}_ups (by decide +kernel) {n}_embed {n}_rigid
    {n}_cheap (by decide +kernel) (by decide +kernel) rfl rfl rfl rfl rfl rfl rfl
""")


def generate() -> dict[Path, str]:
    sources = doubles.sources()
    files = {}
    for i, words in enumerate(GROUPS):
        name = f"FastExtensions{i}"
        header = graphs.header(
            ["FastExtension"], f"Rigid beat extensions, part {i + 1}",
            """The maximal points separate principal upper sets. Short paths break the remaining
symmetries. Each extension dismantles onto the original order.""")
        header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_extensions.py")
        header = header.replace("module\n", "module\n\npublic import TopologyByExample.Slices.FiniteT0.MapSearchCode")
        ns = "TopologyByExample.FinitePoset." + name
        body = [header, f"namespace {ns}\n\nopen MapSearch\n\nset_option maxRecDepth 20000"]
        body.extend(emit(w, source_code(sources[w])) for w in words)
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
