---
name: A one-point compactification is separable iff the space is
kind: transfer
operator: one-point-compactification
rule: iff-all
property: separable
status: lean
lean: TopologyByExample.separableSpace_onePoint_iff
---
## Statement

$X^*$ is [separable](../properties/separable.md) if and only if $X$ is separable.

## Proof

*If $X$ is separable.* Let $D \subseteq X$ be countable and dense in $X$. Then
$D \cup \{\infty\}$ is countable. It is dense in $X^*$: a nonempty open set $W$ of
$X^*$ either contains $\infty$, or is a nonempty open set of $X$ and so meets $D$.

*If $X^*$ is separable.* Let $E \subseteq X^*$ be countable and dense. Then
$E \cap X$ is countable, and it is dense in $X$: a nonempty open set $U$ of $X$ is
open in $X^*$ and does not contain $\infty$, so it meets $E$ in a point of $X$.
$\blacksquare$
