---
name: 'Countably compact KC Toronto spaces are sequentially discrete'
kind: implication
hypotheses: [toronto, countably-compact, kc-space]
conclusion: sequentially-discrete
status: lean
lean: TopologyByExample.HalfLineBridges.Toronto.kc
---
## Statement

A [countably compact](../properties/countably-compact.md)
[KC](../properties/kc-space.md) [Toronto space](../properties/toronto.md)
is [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Removing any point leaves a countably compact subspace. For finite
spaces this is immediate. For infinite spaces the complement of
one point has the cardinality of the whole space, so is homeomorphic
to it. The [puncture test](countably-compact-kc-punctures-sequentially-discrete.md)
now applies. $\blacksquare$
