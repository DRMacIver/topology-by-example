---
name: A disjoint sum is Hausdorff iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: t2
axioms: []
status: lean
lean: TopologyByExample.t2Space_sum_iff
---
## Statement

$X \sqcup Y$ is Hausdorff if and only if $X$ and $Y$ are both Hausdorff.

## Proof

*If $X$ and $Y$ are Hausdorff.* Let $p \ne q$ in $X \sqcup Y$. If $p$ and $q$ lie
in the same summand, say $X$, they have disjoint open neighbourhoods in $X$, and
these are open in $X \sqcup Y$. If $p \in X$ and $q \in Y$, the open sets $X$ and
$Y$ separate them.

*If $X \sqcup Y$ is Hausdorff.* Each of $X$ and $Y$ is a subspace of
$X \sqcup Y$, and a subspace of a Hausdorff space is Hausdorff: intersect
disjoint open neighbourhoods in the larger space with the subspace.
$\blacksquare$
