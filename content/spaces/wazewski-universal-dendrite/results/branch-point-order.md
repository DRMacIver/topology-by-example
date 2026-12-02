---
name: Countably infinite neighbourhood order at branch points
status: lean
lean: TopologyByExample.UniversalDendriteConstruction.branch_neighborhood_order
references:
  - {source: nadler-continuum-theory, locator: "9.3, pp. 141–142; 10.20.1, p. 173; 10.37, pp. 181–185"}
---
## Statement

Every branch point $c$ of $D_\omega$ has neighbourhood-boundary order
$\aleph_0$. More explicitly:

- Every open neighbourhood $U$ of $c$ contains an open neighbourhood
  $V$ of $c$ with finite boundary.
- For every $n\in\mathbb N$, there is an open neighbourhood $U$ of
  $c$ such that the boundary of every open neighbourhood
  $c\in V\subseteq U$ contains at least $n+1$ points.

## Proof

Every dendrite has a
[finite-boundary neighbourhood basis](../../../theorems/dendrite-finite-boundary-neighborhoods.md).
For the second assertion, the puncture at a branch point of $D_\omega$
has [infinitely many components](branch-points.md).
Choose one point from each of $n+1$ distinct components and exclude
these finitely many points from $U$. Each selected component accumulates
at $c$, so meets any smaller open neighbourhood $V$ of $c$. It also
contains its selected point outside $V$. Connectedness forces a
boundary point of $V$ in that component. Distinct components give
distinct boundary points. This is the
[general boundary lower-bound argument](../../../theorems/infinite-components-boundary-lower-bounds.md).
The two assertions give order at most $\aleph_0$ and exclude every
finite order, respectively. $\blacksquare$
