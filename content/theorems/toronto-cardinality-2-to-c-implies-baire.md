---
name: Toronto spaces of cardinality $2^{\mathfrak c}$ are Baire
kind: implication
hypotheses: [toronto, cardinality-2-to-c]
conclusion: baire
status: lean
lean: TopologyByExample.TorontoCategory.baire_power_continuum
---
## Statement

Every [Toronto space](../properties/toronto.md) of
[cardinality $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md) is
[Baire](../properties/baire.md).

## Proof

By König's theorem, $\operatorname{cf}(2^{\mathfrak c})>\mathfrak c$. Hence the
[uncountable cofinality criterion](toronto-uncountable-cofinality-implies-baire.md)
applies. $\blacksquare$
