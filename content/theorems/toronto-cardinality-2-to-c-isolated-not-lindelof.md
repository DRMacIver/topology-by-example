---
name: Toronto spaces of cardinality $2^{\mathfrak c}$ with an isolated point are not Lindelöf
kind: implication
hypotheses: [toronto, cardinality-2-to-c, has-isolated-point]
conclusion: ~lindelof
status: lean
lean: TopologyByExample.TorontoCovers.not_lindelof_power_continuum
---
## Statement

A [Toronto space](../properties/toronto.md) of
[cardinality $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md)
with an [isolated point](../properties/has-isolated-point.md) cannot be
[Lindelöf](../properties/lindelof.md).

## Proof

König's theorem gives
$\operatorname{cf}(2^{\mathfrak c})>\mathfrak c>\aleph_0$.
The [cofinality bound for subcovers](toronto-isolated-lindelof-cofinality.md)
therefore excludes a countable subcover for some open cover.
$\blacksquare$
