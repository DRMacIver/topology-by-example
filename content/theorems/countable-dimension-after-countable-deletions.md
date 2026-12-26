---
name: Countable dimension after countable deletions
kind: general
concerns:
  properties:
  - hereditarily-lindelof
  - countable-tightness
  - countable-dimensional
  - countable
status: lean
lean: TopologyByExample.CountableDeletion.countable_of_countableDimensional
---
## Statement

Let $X$ be [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
with [countable tightness](../properties/countable-tightness.md).
Refine its topology by allowing countably many points to be deleted from
open sets. If the refinement is
[countable-dimensional](../properties/countable-dimensional.md), then
$X$ is countable.

## Proof

Every zero-dimensional subspace is regular, hence
[countable](regular-subspaces-after-countable-deletions.md). A countable
union of these subspaces is countable. $\blacksquare$
