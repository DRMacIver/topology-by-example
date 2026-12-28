---
name: Lindelöf modifications of Alster $\Delta$-spaces
kind: implication
hypotheses: [delta-set-space, alster]
conclusion: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.CompactRefinements.alster
lean_proof: TopologyByExample.CompactRefinements.alster (.inl h1) h2
---
## Statement

Every [Alster](../properties/alster.md)
[$\Delta$-space](../properties/delta-set-space.md)
has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

Every compact subspace is a $\Delta$-space, by restricting open expansions to it.
Thus every compact subspace has a
[Lindelöf $G_\delta$ modification](compact-discrete-covers-lindelof-modification.md).
This [suffices in an Alster space](alster-compact-implies-lindelof-gdelta-modification.md).
$\blacksquare$
