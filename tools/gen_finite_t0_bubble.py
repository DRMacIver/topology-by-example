"""Find a twisted mod-three cocycle on the archived 84-point order."""

import argparse

from gen_finite_t0_acyclic84 import ORDER, finite, pi, presentation

OUTPUT = finite.DIRECTORY / "FiniteT0Bubble.lean"


def labels():
    edges = pi.edge_list(ORDER)
    return dict(zip(edges, map(tuple, presentation().tietze.fwd), strict=True))


def flags(edges):
    above = [[] for _ in ORDER]
    for a, b in edges:
        above[a].append(b)
    for a, b in edges:
        for c in above[b]:
            for d in above[c]:
                yield a, b, c, d


def weights():
    """Eliminate in lexicographic order, then turn on one free coordinate."""
    words = labels()
    basis = {}
    for t in flags(words):
        # The first face changes the initial vertex, hence the sheet.
        assert words[t[:2]] in ((), (5,))
        row = {t[:i] + t[i+1:]: (-1)**i for i in range(4)}
        if words[t[:2]]:
            row[t[1:]] = -1
        while row:
            pivot = max(row)
            factor = row[pivot]
            if pivot not in basis:
                basis[pivot] = {k: factor * v % 3 for k, v in row.items()}
                break
            for k, v in basis[pivot].items():
                row[k] = (row.get(k, 0) - factor * v) % 3
                if not row[k]:
                    del row[k]

    # This free coordinate pairs nontrivially with the octahedron.
    result = {(19, 51, 74): 1}
    for key, row in sorted(basis.items()):
        value = -sum(result.get(k, 0) * v for k, v in row.items()) % 3
        if value:
            result[key] = value
    return result


def generate():
    header = finite.graphs.header(["Acyclic84"], "Twisted face equations on the 84-point order",
        """The first face of a tetrahedron changes the starting sheet. The
only nonempty transition word needed by the cocycle is the single letter 5.
The six vertices in the last check form the detecting octahedron.""")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_bubble.py")
    header = header.replace("/-!", "import TopologyByExample.Crosswalk.AssertDecl\n\n/-!")
    cases = "\n".join(f"  | {a}, {b}, {c} => {v}" for (a, b, c), v in sorted(weights().items()))
    return header + """
namespace TopologyByExample.FinitePoset.Pi1Cert.Examples.Bubble

open HomologyCert

/-- Triangle coefficients represented by residues. -/
def weight : ℕ → ℕ → ℕ → ℕ
""" + cases + """
  | _, _, _ => 0

/-- Transport along an edge in the spanning-tree coordinates. -/
def word (a b : ℕ) : List ℕ :=
  acyclic84Tietze.fwd.getD (acyclic84Pairs.idxOf (a,b)) []

/-- The tuple enumerator records chains from top to bottom. -/
def checkFace : List ℕ → Bool
  | [d,c,b,a] =>
    let u := weight b c d
    let flip := word a b == [5]
    (u == 0 || word a b == [] || flip) &&
      (((if flip then 2 else 1) * u + weight a b d) % 3 ==
        (weight a c d + weight a b c) % 3)
  | _ => false

set_option maxRecDepth 10000 in
theorem checked : (levelTuples acyclic84Code 4).all checkFace = true := by decide +kernel

theorem octahedron : ∀ i j k : Bool,
    let a := if i then 24 else 20
    let b := if j then 60 else 55
    let c := if k then 80 else 62
    ltb acyclic84Code a b = true ∧ ltb acyclic84Code b c = true ∧
    word a b = [] ∧ word b c = [] ∧ weight a b c = (if i && j && k then 1 else 0) := by
  decide +kernel

assert_standard_axioms checked
assert_standard_axioms octahedron

end TopologyByExample.FinitePoset.Pi1Cert.Examples.Bubble
"""


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_text() != generate():
            raise SystemExit(f"Stale file {OUTPUT}")
    else:
        OUTPUT.write_text(generate())
