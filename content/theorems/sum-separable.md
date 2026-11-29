---
name: A disjoint sum is separable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: separable
axioms: []
status: lean
lean: TopologicalSpace.separableSpace_sum_iff
---
## Statement

$X \sqcup Y$ is separable if and only if $X$ and $Y$ both are.

## Proof

If $D_X \subseteq X$ and $D_Y \subseteq Y$ are countable and dense, $D_X \cup D_Y$
is countable and meets every nonempty open $W \subseteq X \sqcup Y$: one of
$W \cap X$, $W \cap Y$ is nonempty and open in its summand. Conversely, if
$D$ is countable and dense in $X \sqcup Y$, then $D \cap X$ is dense in $X$: a
nonempty open subset of $X$ is open in $X \sqcup Y$, so it meets $D$, and the
common points lie in $X$. Likewise for $Y$. $\blacksquare$

Mathlib has this as `TopologicalSpace.separableSpace_sum_iff`.
