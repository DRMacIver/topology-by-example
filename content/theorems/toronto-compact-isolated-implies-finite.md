---
name: Compact Toronto spaces with an isolated point are finite
kind: implication
hypotheses: [toronto, compact, has-isolated-point]
conclusion: finite
status: lean
lean: TopologyByExample.TorontoCovers.finite_of_compact
---
## Statement

Every [compact](../properties/compact.md) [Toronto space](../properties/toronto.md)
with an [isolated point](../properties/has-isolated-point.md) is
[finite](../properties/finite.md).

## Proof

If $X$ were infinite, there would be an
[open cover whose subcovers all have size at least $\operatorname{cf}(|X|)$](toronto-isolated-cover-bound.md).
An infinite cardinal has infinite cofinality, so this cover would have
no finite subcover. $\blacksquare$
