---
name: An open extension is T₀ iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.OpenExtension.t0Space_iff
---
## Statement

$X^{\triangledown}$ is [T₀](../properties/t0.md) if and only if $X$ is T₀.

## Proof

*If $X$ is T₀.* Let $a \ne b$ in $X^{\triangledown}$. If both lie in $X$, an open set of $X$ contains exactly one of them, and it is open in $X^{\triangledown}$. Otherwise one of them is $p$, and the open set $X$ contains the other but not $p$.

*If $X^{\triangledown}$ is T₀.* By the theorem that [$X$ is an open subspace of $X^{\triangledown}$](open-extension-open-subspace.md), $X$ is a subspace of a T₀ space, so it is T₀ by the theorem that [subspaces of T₀ spaces are T₀](subspace-t0.md). $\blacksquare$
