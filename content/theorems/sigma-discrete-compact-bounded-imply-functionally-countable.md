---
name: Real images of compact-bounded $\sigma$-discrete spaces
kind: implication
hypotheses: [sigma-discrete, compact-bounded]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.CompactRefinements.functionallyCountable
lean_proof: TopologyByExample.CompactRefinements.functionallyCountable (.inr inferInstance) h2
---
## Statement

Every [compact-bounded](../properties/compact-bounded.md)
[$\sigma$-discrete](../properties/sigma-discrete.md) space
is [functionally countable](../properties/functionally-countable.md).

## Proof

Every compact subspace is $\sigma$-discrete, by restricting the discrete cover to it.
Thus each compact subspace has a
[Lindelöf $G_\delta$ modification](compact-discrete-covers-lindelof-modification.md)
and hence is
[functionally countable](lindelof-gdelta-modification-implies-functionally-countable.md).
By the [compact subset test](compact-bounded-functionally-countable.md)
the whole space is functionally countable. $\blacksquare$
