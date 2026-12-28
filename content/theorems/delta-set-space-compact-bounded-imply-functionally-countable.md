---
name: Real images of compact-bounded $\Delta$-spaces
kind: implication
hypotheses: [delta-set-space, compact-bounded]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.CompactRefinements.functionallyCountable
lean_proof: TopologyByExample.CompactRefinements.functionallyCountable (.inl h1) h2
---
## Statement

Every [compact-bounded](../properties/compact-bounded.md)
[$\Delta$-space](../properties/delta-set-space.md)
is [functionally countable](../properties/functionally-countable.md).

## Proof

Every compact subspace is a $\Delta$-space, by restricting open expansions to it.
Thus each compact subspace has a
[Lindelöf $G_\delta$ modification](compact-discrete-covers-lindelof-modification.md)
and hence is
[functionally countable](lindelof-gdelta-modification-implies-functionally-countable.md).
By the [compact subset test](compact-bounded-functionally-countable.md)
the whole space is functionally countable. $\blacksquare$
