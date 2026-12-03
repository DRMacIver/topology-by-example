---
name: Countably infinite neighbourhood order at branch points
status: lean
lean: TopologyByExample.UniversalDendriteConstruction.branch_neighborhood_order
references:
  - {source: nadler-continuum-theory, locator: "9.3, pp. 141–142; 10.20.1, p. 173; 10.37, pp. 181–185"}
---
## Statement

Every branch point $c$ of $D_\omega$ has *neighbourhood-boundary order $\aleph_0$*,
meaning:

- Every open neighbourhood $U$ of $c$ contains an open neighbourhood $V$ of
  $c$ with finite boundary.
- For every $n \in \mathbb{N}$, there is an open neighbourhood $U$ of $c$
  such that the boundary of every open neighbourhood $V$ with
  $c \in V \subseteq U$ contains at least $n + 1$ points.

## Proof

Every dendrite has a
[neighbourhood base of open sets with finite boundary](../../../theorems/dendrite-finite-boundary-neighborhoods.md),
which gives the first assertion.

For the second assertion, removing a branch point $c$ from $D_\omega$ leaves
[infinitely many connected components](branch-points.md). Given
$n \in \mathbb{N}$, choose one point $x_k$ from each of $n + 1$ distinct
components $K_0, \dots, K_n$ of $D_\omega \setminus \{c\}$, and put
$U = D_\omega \setminus \{x_0, \dots, x_n\}$. Because $D_\omega$ is
connected and locally connected, each $K_k$ is open in $D_\omega \setminus \{c\}$
and cannot be closed in $D_\omega$, so $c \in \overline{K_k}$. Hence every
open neighbourhood $V$ of $c$ with $V \subseteq U$ meets $K_k$ while
omitting $x_k \in K_k$. Connectedness of $K_k$ therefore produces a
boundary point of $V$ inside $K_k$. Since the components $K_0, \dots, K_n$
are pairwise disjoint, these $n + 1$ boundary points are distinct. This is
an instance of the
[general boundary lower-bound theorem](../../../theorems/infinite-components-boundary-lower-bounds.md).
$\blacksquare$
