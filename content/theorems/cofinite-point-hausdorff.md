---
name: Detecting Hausdorffness by the dimension of a cofinite-point extension
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.t1, ~result.dim-at-most-one, arg1.t2]
status: lean
lean: TopologyByExample.CofinitePoint.t2_of_dimAtMostOne
lean_proof: fun h k ↦ @TopologyByExample.CofinitePoint.t2_of_dimAtMostOne X _ h k
---
## Statement

Let $X$ be a [T₁](../properties/t1.md) space. If its
[cofinite-point extension](../operators/cofinite-point.md) $E(X)$ has
[dimension at most one](../properties/dim-at-most-one.md), then $X$
is [Hausdorff](../properties/t2.md). Thus the
[dimension bound](cofinite-point-dim-at-most-one.md) characterises
Hausdorffness among T₁ spaces.

## Proof

Let $p$ be the added point and let $x,y$ be distinct points of
$X$. The extension is [T₁](cofinite-point-t1.md), so the complements of
$\{x,y\}$, $\{p,y\}$ and $\{p,x\}$ form an open cover. In a shrinking of
multiplicity at most two the respective members $V_p,V_x,V_y$ must still
contain $p,x,y$. The intersection $V_x\cap V_y$ misses $V_p$, so it is
finite and hence closed. Removing it from $V_x$ leaves disjoint open
neighbourhoods of $x$ and $y$ in $X$. $\blacksquare$
