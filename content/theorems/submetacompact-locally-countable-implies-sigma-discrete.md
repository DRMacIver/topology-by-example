---
name: 'Submetacompact locally countable spaces are σ-discrete'
kind: implication
hypotheses: [submetacompact, locally-countable]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.HalfLineBridges.countable_discrete
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[locally countable](../properties/locally-countable.md) space is
[σ-discrete](../properties/sigma-discrete.md). No separation axiom is needed.

## Proof

Each countable neighbourhood is
[σ-discrete](countable-implies-sigma-discrete.md) by its decomposition
into singletons. Apply the
[local criterion](submetacompact-local-sigma-discrete.md). $\blacksquare$
