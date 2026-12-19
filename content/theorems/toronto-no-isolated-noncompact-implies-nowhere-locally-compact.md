---
name: Noncompact Toronto spaces without isolated points are nowhere locally compact
kind: implication
hypotheses: [toronto, ~has-isolated-point, ~compact]
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.TorontoSpace.nowhereLocallyCompact
---
## Statement

Every [noncompact](../properties/compact.md)
[Toronto space](../properties/toronto.md) without
[isolated points](../properties/has-isolated-point.md) is
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Such a space is infinite. A compact subset with nonempty interior
would be [homeomorphic to the whole space](toronto-interior-homeomorphic.md),
contradicting noncompactness. $\blacksquare$
