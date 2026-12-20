---
name: An open set with disjoint translates is clopen
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous]
status: lean
lean: TopologyByExample.HomogeneousCut.isClopen_open_block
---
## Statement

In a separable [countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space let $B$ be an open set such that any two of its images under
self-homeomorphisms are equal or disjoint. Then $B$ is clopen.

## Proof

The union of all these images is invariant under all homeomorphisms.
Thus its complement is [open](separable-cdh-finite-invariant.md).
Adjoining to this complement all the images distinct from $B$ gives
the complement of $B$, so that too is open. $\blacksquare$
