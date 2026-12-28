---
name: Countable compact subsets under the δ property and countable pseudocharacter
kind: implication
hypotheses: [kc-space, delta-space, gdelta-points]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.CompactSetsCountable.of_delta
---
## Statement

A [$KC$ space](../properties/kc-space.md) with the
[Gerlits–Nagy δ property](../properties/delta-space.md)
and [$G_\delta$ points](../properties/gdelta-points.md)
has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

A compact subspace is closed by the $KC$ assumption, so it
[inherits the δ property](delta-space-inducing-closed-range.md).
By compactness it is metacompact and hence
[Rothberger](delta-space-metacompact-implies-rothberger.md).
Its points remain $G_\delta$, so the
[Rothberger compact subset theorem](rothberger-gdelta-points-compact-sets-countable.md)
applied within the subspace makes it countable. $\blacksquare$
