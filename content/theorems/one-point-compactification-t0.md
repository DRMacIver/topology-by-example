---
name: A one-point compactification is T₀ iff the space is
kind: transfer
operator: one-point-compactification
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.t0Space_onePoint_iff
---
## Statement

$X^*$ is [T₀](../properties/t0.md) if and only if $X$ is T₀.

## Proof

*If $X$ is T₀.* Let $a \ne b$ in $X^*$. If both lie in $X$, an open set of $X$
containing exactly one of them is open in $X^*$. Otherwise one of them is
$\infty$, and the open set $X$ contains the other but not $\infty$.

*If $X^*$ is T₀.* The space $X$ is a subspace of $X^*$, so it is T₀ by the
theorem that [subspaces of T₀ spaces are T₀](subspace-t0.md). $\blacksquare$
