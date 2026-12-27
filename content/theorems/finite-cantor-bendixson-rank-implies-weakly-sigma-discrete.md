---
name: "Finite Cantor–Bendixson rank gives weak σ-discreteness"
kind: implication
hypotheses: [finite-cantor-bendixson-rank]
conclusion: weakly-sigma-discrete
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.of_finiteRank
---
## Statement

Every space of [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)
is [weakly σ-discrete](../properties/weakly-sigma-discrete.md).

## Proof

Start with $X$ and repeatedly discard all points isolated in
the current subspace, until nothing remains. At each step the
discarded points form a discrete set, open in that subspace, so
the remaining set is closed in $X$ by induction. List the discarded
sets in reverse order and append empty sets. The initial unions
are precisely the successive closed remainders, read in reverse. $\blacksquare$
