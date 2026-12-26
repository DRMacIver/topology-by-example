---
name: Covering dimension one and the cofinite point
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.t2, result.dim-at-most-one]
  - [~arg1.t1, ~result.dim-at-most-one, arg1.t2]
status: lean
lean: TopologyByExample.CofinitePoint.dimAtMostOne
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.CofinitePoint.dimAtMostOne,
  fun _ _ ↦ TopologyByExample.CofinitePoint.t2_of_dimAtMostOne⟩
---
## Statement

For a [T₁](../properties/t1.md) space $X$, the
[cofinite-point extension](../operators/cofinite-point.md) $E(X)$ has
[dimension at most one](../properties/dim-at-most-one.md) if and only if
$X$ is [Hausdorff](../properties/t2.md).

## Proof

*If $X$ is Hausdorff.* Given a finite open cover of $E(X)$, keep a
member $U$ containing the new point $p$. The finite set $E(X)\setminus U$
lies in $X$. Give its points pairwise disjoint open neighbourhoods in $X$
by separating each pair and taking finite intersections at each point.
Shrink each neighbourhood inside a cover member containing its centre.
These neighbourhoods are open in $E(X)$. For each member other than $U$,
take the union of the neighbourhoods assigned to it. These unions together
with $U$ cover $E(X)$, and the members other than $U$ are pairwise disjoint.

*If $E(X)$ has dimension at most one.* Let $x,y$ be distinct points of
$X$. The extension is [T₁](cofinite-point-t1.md), so the complements of
$\{x,y\}$, $\{p,y\}$ and $\{p,x\}$ form an open cover. In a shrinking of
multiplicity at most two the respective members $V_p,V_x,V_y$ must still
contain $p,x,y$. The intersection $V_x\cap V_y$ misses $V_p$, so it is
finite and hence closed. Removing it from $V_x$ leaves disjoint open
neighbourhoods of $x$ and $y$ in $X$. $\blacksquare$
