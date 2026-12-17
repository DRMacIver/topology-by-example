---
property: frechet-urysohn
value: true
status: lean
when: [cofinite]
lean: TopologyByExample.RationalBouquet.frechetUrysohnSpace
lean_proof: "by subst c; exact TopologyByExample.RationalBouquet.frechetUrysohnSpace"
---
For a closure point on an open line use metrizability of that line.
A set missing $\infty$ with $\infty$ in its closure must meet infinitely
many lines. Pick a sequence from the set in pairwise distinct lines.
It converges to $\infty$ since every neighbourhood there contains all
but finitely many lines. For a point of the set take a constant sequence. $\blacksquare$
