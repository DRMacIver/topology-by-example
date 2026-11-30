---
name: The closed extension is T₀ iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.ClosedExtension.t0Space_iff
---
## Statement

$X^+$ is [T₀](../properties/t0.md) if and only if $X$ is T₀.

## Proof

*If $X$ is T₀.* Let $a \ne b$ in $X^+$. If both lie in $X$, some open set $U$ of
$X$ contains exactly one of them, and so does the open set $U \cup \{p\}$ of
$X^+$. Otherwise one of them is $p$, and the open set $\{p\}$ contains it but
not the other.

*If $X^+$ is T₀.* The space $X$ is a subspace of $X^+$, by the theorem that
[a space is a closed subspace of its closed extension](closed-extension-closed-subspace.md),
so it is T₀ by the theorem that [subspaces of T₀ spaces are T₀](subspace-t0.md).
$\blacksquare$
