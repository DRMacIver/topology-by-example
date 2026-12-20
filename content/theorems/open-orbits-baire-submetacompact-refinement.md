---
name: Finite local multiplicity on an open orbit in a Baire submetacompact space
kind: general
concerns:
  properties: [open-orbits, baire, submetacompact]
status: lean
lean: TopologyByExample.OrbitRefinements.good_of_baire
---
## Statement

Let $X$ be a [Baire](../properties/baire.md)
[submetacompact](../properties/submetacompact.md) space with
[open homeomorphism orbits](../properties/open-orbits.md).
Given an open cover $\mathcal U$ and $x\in X$, there is a point $p$
in the orbit of $x$ and an open refinement $\mathcal V$ covering $X$
such that only finitely many members of $\mathcal V$ contain $p$.
Some open neighbourhood of $p$ meets only those members.

## Proof

Choose open refinements $\mathcal V_n$ covering $X$ so that each point
has finite multiplicity in at least one of them. The points belonging
to at most $m$ members of $\mathcal V_n$ form a closed set $F_{n,m}$,
since membership in $m+1$ distinct members persists on a neighbourhood.
The sets $F_{n,m}$ cover $X$. By the Baire property some $F_{n,m}$
contains a nonempty open subset $T$ of the orbit of $x$.

Take $p\in T$ of maximal multiplicity in $\mathcal V_n$ and intersect
$T$ with all members of $\mathcal V_n$ containing $p$. This open
neighbourhood meets no other member, for at any such intersection the
multiplicity would be larger. Thus $\mathcal V=\mathcal V_n$ works. $\blacksquare$
