---
name: Compact subsets of $\Delta$-spaces with $G_\delta$ points
kind: implication
hypotheses: [delta-set-space, gdelta-points]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.CompactRefinements.compactSetsCountable
lean_proof: TopologyByExample.CompactRefinements.compactSetsCountable (.inl h1) h2
---
## Statement

Every [$\Delta$-space](../properties/delta-set-space.md) with
[$G_\delta$ points](../properties/gdelta-points.md) has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Each compact subspace inherits both the
[$\Delta$ property](delta-set-space-continuous-injections.md)
and the $G_\delta$ points. Its $G_\delta$ modification is therefore
[Lindelöf](compact-discrete-covers-lindelof-modification.md) and
[discrete](gdelta-modification-discrete.md), hence countable. $\blacksquare$
