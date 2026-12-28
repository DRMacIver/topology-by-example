---
name: Compact subsets of $\sigma$-discrete spaces with $G_\delta$ points
kind: implication
hypotheses: [sigma-discrete, gdelta-points]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.CompactRefinements.compactSetsCountable
lean_proof: TopologyByExample.CompactRefinements.compactSetsCountable (.inr inferInstance) h2
---
## Statement

Every [$\sigma$-discrete](../properties/sigma-discrete.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Each compact subspace is still
[$\sigma$-discrete](continuous-injection-sigma-discrete.md), so its
[$G_\delta$ modification is Lindelöf](compact-discrete-covers-lindelof-modification.md).
The singletons are still $G_\delta$ in the subspace, making it
[countable](lindelof-gdelta-modification-gdelta-points-implies-countable.md).
$\blacksquare$
