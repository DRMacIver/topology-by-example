---
name: The cofinite refinement preserves exactly the compact sets
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: compact
status: lean
lean: TopologyByExample.CofiniteRefinement.compactSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is
[compact](../properties/compact.md) if and only if $X$ is compact.

## Proof

In fact a subset $K$ is compact in $R(X)$ if and only if it is compact in $X$. The
identity $R(X)\to X$ is continuous, giving one direction.

Conversely suppose $K$ is compact in $X$. Given a cover by opens of $R(X)$, choose for
each $x\in K$ a basic neighbourhood $U_x\setminus F_x$ inside a cover member. Finitely
many $U_x$ cover $K$. The corresponding cover members can miss only points in the
union of the finitely many selected $F_x$. Cover the remaining points individually.
$\blacksquare$
