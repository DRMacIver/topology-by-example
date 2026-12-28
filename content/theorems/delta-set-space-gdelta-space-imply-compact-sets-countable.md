---
name: 'Countability of compact sets in $\Delta$-spaces with $G_\delta$ closed sets'
kind: implication
hypotheses: [delta-set-space, gdelta-space]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.DeltaSetSpace.compactSetsCountable_of_gdelta
---
## Statement

A [$\Delta$-space](../properties/delta-set-space.md) that is also a
[$G_\delta$ space](../properties/gdelta-space.md) has
[only countable compact sets](../properties/compact-sets-countable.md).

## Proof

Each compact subspace inherits the
[$\Delta$ property](delta-set-space-continuous-injections.md).
Every relatively closed set is the trace of a closed set, hence
is again $G_\delta$. The subspace is countably compact and
[therefore countable](countably-compact-delta-set-space-gdelta-space-imply-countable.md).
$\blacksquare$
