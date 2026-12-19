---
name: Countable dispersion in uncountable Toronto spaces
kind: implication
hypotheses: [toronto, ~countable, has-countable-dispersion-set]
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.TorontoCategory.totallyDisconnected
---
## Statement

An uncountable [Toronto space](../properties/toronto.md) has a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
if and only if it is [totally disconnected](../properties/totally-disconnected.md).

## Proof

A countable set has cardinality strictly smaller than that of the space.
Thus the [cardinality bound for dispersion sets](toronto-dispersion-cardinality.md)
gives total disconnectedness. Conversely, the empty set is a dispersion
set in any totally disconnected space. $\blacksquare$
