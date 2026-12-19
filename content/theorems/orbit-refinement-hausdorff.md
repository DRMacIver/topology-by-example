---
name: Hausdorff neighbourhoods and open refinements along homeomorphism orbits
kind: general
concerns:
  properties: [open-orbits, locally-hausdorff, t2, submetacompact, paracompact]
status: lean
lean: TopologyByExample.OrbitRefinements.t2_of_good
---
## Statement

Let $X$ be [locally Hausdorff](../properties/locally-hausdorff.md).
Suppose that for every open cover and $x\in X$ there is an open
refinement $\mathcal V$ covering $X$ and a point $p$ in the homeomorphism
orbit of $x$ such that only finitely many members of $\mathcal V$
contain $p$ and some open neighbourhood $W$ of $p$ meets only those
members. Then $X$ is [Hausdorff](../properties/t2.md).

## Proof

Start with the cover by open Hausdorff subspaces. For distinct $x,y$,
apply the hypothesis at $x$ and choose a homeomorphism $h$ taking
$x$ to $p$. Take $V\in\mathcal V$ containing $h(y)$. If $V$ misses
$W$, we have disjoint open neighbourhoods of $p$ and $h(y)$. Otherwise
$V$ contains $p$, so both points belong to one open Hausdorff subspace,
where they have disjoint open neighbourhoods. Pull these neighbourhoods
back by $h$ to separate $x$ and $y$. $\blacksquare$
