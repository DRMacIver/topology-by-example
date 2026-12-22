---
name: Finite local multiplicity on an open orbit in a paracompact space
kind: general
concerns:
  properties: [open-orbits, paracompact]
status: lean
lean: TopologyByExample.OrbitRefinements.good_of_paracompact
---
## Statement

Let $X$ be [paracompact](../properties/paracompact.md) with
[open homeomorphism orbits](../properties/open-orbits.md).
Given an open cover $\mathcal U$ and $x\in X$, there is a point $p$
in the orbit of $x$ and an open refinement $\mathcal V$ covering $X$
such that only finitely many members of $\mathcal V$ contain $p$.
Some open neighbourhood of $p$ meets only those members.

## Proof

Take a locally finite open refinement $\mathcal V$ covering $X$.
Choose an open neighbourhood $T$ of $x$ inside its orbit meeting
only finitely many members. Take $p\in T$ belonging to as many
members as possible and intersect $T$ with all those members.
Any further member meeting this neighbourhood would give a point
of $T$ belonging to more members than $p$. $\blacksquare$
