---
value: true
status: lean
lean: TopologyByExample.LabelledClosed.noInfiniteDiscrete
---
## Proof

Let $D$ be discrete. For each $A\in\mathcal A$ the intersection
$D\cap A$ is finite. Indeed, if it contains a nonzero point $x$,
any basic neighbourhood isolating $x$ in $D$ contains all but finitely
many points of $A$. Its [finite list of deletions](index.md)
cannot include $A\setminus\{0\}$, and each other member of the
almost-disjoint family meets $A$ only finitely.

Thus every nonempty open set contains all but finitely many points
of $D$. If $D$ is nonempty, apply this to a neighbourhood isolating
one of its points. $\blacksquare$
