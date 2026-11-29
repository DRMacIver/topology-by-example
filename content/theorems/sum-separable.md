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

$X \sqcup Y$ is separable if and only if $X$ and $Y$ are both separable.

## Proof

*If $X$ and $Y$ are separable.* Let $D_X \subseteq X$ and $D_Y \subseteq Y$ be
countable dense sets. Then $D_X \cup D_Y$ is countable. It is dense: a nonempty
open set $W$ of $X \sqcup Y$ has $W \cap X$ or $W \cap Y$ nonempty, and that set
is open in its summand, so it meets $D_X$ or $D_Y$ respectively.

*If $X \sqcup Y$ is separable.* Let $D$ be a countable dense subset of
$X \sqcup Y$. Then $D \cap X$ is countable, and it is dense in $X$: a nonempty
open subset of $X$ is open in $X \sqcup Y$, so it meets $D$, and the points of
$D$ that it contains lie in $X$. Exchanging the roles of $X$ and $Y$ gives the
same for $Y$.
$\blacksquare$
