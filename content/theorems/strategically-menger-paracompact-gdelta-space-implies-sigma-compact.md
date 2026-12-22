---
name: Paracompact strategically Menger Gδ spaces are σ-compact
kind: implication
hypotheses: [strategically-menger, paracompact, gdelta-space]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.SatE.sigmaCompact_of_paracompact_gDelta_strategicallyMenger
---
## Statement

Every [paracompact](../properties/paracompact.md)
[strategically Menger](../properties/strategically-menger.md)
[$G_\delta$ space](../properties/gdelta-space.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

Repeating any open cover against a winning strategy yields a countable
subcover, so the space is Lindelöf. Each open set is a countable union
of closed subspaces, hence Lindelöf as well. The
[strategy tree argument](strategically-menger-paracompact-hereditarily-lindelof-implies-sigma-compact.md)
only uses hereditary Lindelöfness for the open complements of the
closed sets $K_h$. Thus it again gives a countable compact cover. $\blacksquare$
