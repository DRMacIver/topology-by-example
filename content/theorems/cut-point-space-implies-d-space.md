---
name: 'Cut-point spaces are $d$-spaces'
kind: implication
hypotheses: [cut-point-space]
conclusion: d-space
status: lean
lean: TopologyByExample.CutPointSpace.dSpace
---
## Statement

Every [cut-point space](../properties/cut-point-space.md) is a
[$d$-space](../properties/d-space.md).

## Proof

The space is [$T_D$](cut-point-space-implies-t-d.md), hence $T_0$.
Let $D$ be nonempty and directed in the specialisation order.
If $D$ contains an open point $p$, no point is strictly above $p$,
so directedness makes $p$ the greatest element of $D$. Otherwise
[all its points are closed](cut-point-space-open-or-closed.md).
A common upper bound in $D$ of two elements must then equal both,
so $D$ is a singleton. In either case the supremum belongs to $D$. $\blacksquare$
