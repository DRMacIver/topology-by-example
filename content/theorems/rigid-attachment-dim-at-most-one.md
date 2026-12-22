---
name: "Rigid attachments of spaces of dimension at most one"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.dim-at-most-one
  - result.dim-at-most-one
status: lean
lean: TopologyByExample.RigidAttachmentOp.dimAtMostOne_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $K$ has [covering dimension at most one](../properties/dim-at-most-one.md), so has $\mathcal R(K)$.

## Proof

*The branches.* Every subspace $Y$ of $T_n$ has covering dimension at most one.
Call $h$ an *irrational height* for the edge $e$ if $h = q \sqrt 2 \cdot 2^{-e}$
with $q$ rational and $0 < h < 2^{-e}$. Let $A$ be the set of points of $Y$ whose
coordinate on some edge $e$ is an irrational height for $e$. No edge starts at
such a height, so such a point is the point of $e$ at that height; hence $A$ is
countable, and therefore zero-dimensional. In $B = Y \setminus A$ the sets
$\{z : z_e < h\}$ and $\{z : z_e > h\}$, with $h$ an irrational height for $e$,
are clopen. Irrational heights are dense in $[0, 2^{-e}]$, so finite
intersections of these sets form a base of $B$, and $B$ is zero-dimensional. A
separable metrizable space that is the union of two zero-dimensional subspaces
has covering dimension at most one.

*The attachment.* $\mathcal R(K)$ is the union of $K \times \{0\}$ and the sets
$\{d_n\} \times T_n$, countably many closed subspaces, each of covering dimension
at most one. $\mathcal R(K)$ is metrizable, hence normal, and in a normal space a
countable union of closed subspaces of covering dimension at most $m$ has
covering dimension at most $m$. $\blacksquare$
