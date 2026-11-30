---
name: Every wedge is compact
status: lean
lean: TopologyByExample.Mysior.isCompact_wedge
order: 6
---
## Statement

For every $x \in \mathbb{R}$ the wedge $W_x$ is compact.

## Proof

Let $\mathcal{U}$ be a family of open sets covering $W_x$. Some $U \in \mathcal{U}$
contains $(x, 0)$, and so all but finitely many points of $W_x$. Choosing one
member of $\mathcal{U}$ for each of the remaining points, together with $U$,
gives a finite subcover. $\blacksquare$
