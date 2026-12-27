---
name: Arbitrarily small nondegenerate subcontinua through a point
kind: general
concerns:
  properties: [connected, compact, metrizable]
status: lean
lean: TopologyByExample.MillerTheory.exists_local_subcontinuum
---
## Statement

Let $B$ be a closed connected subset with at least two points of a
metric space in which all closed balls are compact. Every neighbourhood
of a point $p\in B$ contains a compact connected subset of $B$ that
contains $p$ and at least one other point.

## Proof

Choose $r>0$ so that the closed $r$-ball about $p$ lies in the given
neighbourhood and misses some point of $B$. Put
$F=\{x\in B:d(x,p)\le r\}$ and let $D$ be the component of $p$ in
$F$. It is compact since $F$ is compact and components are closed.

Suppose $D$ misses $\{x\in F:d(x,p)=r\}$. By the
[component theorem for compact Hausdorff spaces](compact-t2-component-quasi-component.md),
each point of this sphere is excluded by some clopen neighbourhood
of $p$ in $F$. By compactness of the sphere, finitely many suffice.
Their intersection is a clopen neighbourhood of $p$ in $F$ lying in
the open $r$-ball. It is closed in $B$ since $F$ is closed in $B$,
and open there since it lies in the relative interior of $F$ in $B$.
This contradicts connectedness of $B$, since $F$ misses a point of
$B$. Thus $D$ meets the sphere and has the required properties.
$\blacksquare$
