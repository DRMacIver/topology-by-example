---
name: A disjoint sum is metacompact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: metacompact
axioms: []
status: lean
lean: TopologyByExample.metacompactSpace_sum_iff
---
## Statement

The disjoint sum $X \sqcup Y$ is [metacompact](../properties/metacompact.md) if
and only if $X$ and $Y$ are both metacompact.

## Proof

*If $X$ and $Y$ are metacompact.* Given an open cover $\mathcal{U}$ of
$X \sqcup Y$, restrict $\mathcal{U}$ to $X$ and to $Y$, take point-finite open
refinements $\mathcal{V}_X$ on $X$ and $\mathcal{V}_Y$ on $Y$, and take the
union of their images in $X \sqcup Y$. Because the two summands are disjoint
open subsets, this yields a point-finite open refinement of $\mathcal{U}$.

*If $X \sqcup Y$ is metacompact.* Given an open cover $\mathcal{U}$ of $X$,
adjoin the open set $Y$ to form an open cover of $X \sqcup Y$, take a
point-finite open refinement $\mathcal{V}'$, and intersect the members of
$\mathcal{V}'$ that meet $X$ with $X$. This gives a point-finite open
refinement of $\mathcal{U}$. Exchanging the roles of $X$ and $Y$ gives the same
for $Y$. $\blacksquare$
