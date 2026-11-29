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

$X \sqcup Y$ is Hausdorff if and only if $X$ and $Y$ both are.

## Proof

Suppose $X$ and $Y$ are Hausdorff and $p \ne q$ in $X \sqcup Y$. If both lie in
$X$, disjoint open neighbourhoods in $X$ are open in the sum; likewise in $Y$.
If $p \in X$ and $q \in Y$, the open sets $X$ and $Y$ separate them.
Conversely, a subspace of a Hausdorff space is Hausdorff (intersect the
separating sets with the subspace), and $X$, $Y$ are subspaces of the sum.
$\blacksquare$
