---
name: Small and $G_\delta$ diagonals at infinity
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.kc-space, ~arg1.sigma-compact, ~arg1.small-diagonal, result.small-diagonal]
  - [~arg1.kc-space, ~arg1.sigma-compact, ~arg1.gdelta-diagonal, result.gdelta-diagonal]
  - [~result.gdelta-diagonal, arg1.gdelta-diagonal]
  - [~result.gdelta-points, arg1.sigma-compact]
status: lean
lean: TopologyByExample.SmallDiagonal.onePoint
lean_proof: >-
  ⟨fun _ _ h ↦ TopologyByExample.SmallDiagonal.onePoint h,
  fun _ _ h ↦ TopologyByExample.gdeltaDiagonal_onePoint h,
  TopologyByExample.gdeltaDiagonal_of_onePoint,
  TopologyByExample.sigmaCompact_of_gdeltaPoints_onePoint⟩
---
## Statement

Let $X^*$ be the [one-point compactification](../operators/one-point-compactification.md)
of $X$. For a [$\sigma$-compact](../properties/sigma-compact.md)
[$KC$ space](../properties/kc-space.md), a
[small diagonal](../properties/small-diagonal.md) or a
[$G_\delta$-diagonal](../properties/gdelta-diagonal.md) in $X$
gives the same property in $X^*$.

For any $X$, a $G_\delta$-diagonal in $X^*$ restricts to one in $X$,
and if [all points of $X^*$ are $G_\delta$](../properties/gdelta-points.md)
then $X$ is $\sigma$-compact.

## Proof

The complements of open neighbourhoods of $\infty$ are precisely the
closed compact subsets of $X$. Hence if $\{\infty\}$ is $G_\delta$
then $X$ is $\sigma$-compact. Conversely, if $X$ is $\sigma$-compact
and $KC$, a countable compact cover consists of closed sets, so
$\{\infty\}$ is $G_\delta$.

The assertion for small diagonals now follows by
[adjoining a single point](closed-gdelta-point-small-diagonal.md).
For the other assertion, a $G_\delta$-diagonal in the open subspace
$X$ is $G_\delta$ in $(X^*)^2$. Adding the $G_\delta$ singleton
$\{(\infty,\infty)\}$ gives the diagonal of $X^*$. Restriction to
$X^2$ preserves $G_\delta$ sets. $\blacksquare$
