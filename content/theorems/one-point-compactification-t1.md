---
name: A one-point compactification is T₁ iff the space is
kind: transfer
operator: one-point-compactification
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.t1Space_onePoint_iff
---
## Statement

$X^*$ is [T₁](../properties/t1.md) if and only if $X$ is T₁.

## Proof

*If $X$ is T₁.* The point $\infty$ is closed, since its complement $X$ is open.
For $x \in X$ the set $\{x\}$ is closed in $X$ and compact, so its complement
$\{\infty\} \cup (X \setminus \{x\})$ is open in $X^*$, and $\{x\}$ is closed.

*If $X^*$ is T₁.* The space $X$ is a subspace of $X^*$, so it is T₁ by the
theorem that [subspaces of T₁ spaces are T₁](subspace-t1.md). $\blacksquare$
