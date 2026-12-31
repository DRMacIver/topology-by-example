---
name: A Sierpiński join is T₀ iff both summands are
kind: transfer
operator: sierpinski-join
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.SierpinskiJoin.t0Space_iff
---
## Statement

$X \triangleleft Y$ is [$T_0$](../properties/t0.md) if and only if both $X$ and $Y$ are $T_0$.

## Proof

*If $X$ and $Y$ are $T_0$.* Distinct points in the same summand are separated in that summand's subspace topology; $X$ is closed and $Y$ is open, so the open set $Y$ separates any point of $Y$ from any point of $X$.

*If $X \triangleleft Y$ is $T_0$.* Both $X$ and $Y$ are subspaces of $X \triangleleft Y$, and [$T_0$ is hereditary](../theorems/subspace-t0.md). $\blacksquare$
