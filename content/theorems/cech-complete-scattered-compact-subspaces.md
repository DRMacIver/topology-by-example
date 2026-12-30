---
name: Compact subsets detect scatteredness in Čech-complete spaces
kind: general
concerns: {properties: [cech-complete, scattered, compact]}
status: lean
lean: TopologyByExample.CechCompleteSpace.scattered_of_compact_subspaces
references:
  - {source: kakol-leiderman-2021-distinguished, locator: "proof of Theorem 3.4 (arXiv version)", note: "states this criterion"}
---
## Statement

A [Čech-complete](../properties/cech-complete.md) space is
[scattered](../properties/scattered.md) if all its compact subspaces
are scattered.

## Proof

Otherwise a compact subspace would
[map continuously onto Cantor space](cech-complete-compact-cantor-surjection.md).
The [Hausdorff images of compact scattered spaces](compact-scattered-hausdorff-image.md)
are scattered, whereas [Cantor space is not scattered](contains-cantor-set-not-scattered.md).
$\blacksquare$
