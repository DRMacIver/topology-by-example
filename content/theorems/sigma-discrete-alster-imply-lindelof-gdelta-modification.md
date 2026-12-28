---
name: Lindelöf modifications of Alster $\sigma$-discrete spaces
kind: implication
hypotheses: [sigma-discrete, alster]
conclusion: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.CompactRefinements.alster
lean_proof: TopologyByExample.CompactRefinements.alster (.inr inferInstance) h2
---
## Statement

Every [Alster](../properties/alster.md)
[$\sigma$-discrete](../properties/sigma-discrete.md) space
has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

Every compact subspace is $\sigma$-discrete, by restricting the discrete cover to it.
Thus every compact subspace has a
[Lindelöf $G_\delta$ modification](compact-discrete-covers-lindelof-modification.md).
This [suffices in an Alster space](alster-compact-implies-lindelof-gdelta-modification.md).
$\blacksquare$
