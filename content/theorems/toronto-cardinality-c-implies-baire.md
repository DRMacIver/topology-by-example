---
name: Toronto spaces of cardinality $\mathfrak c$ are Baire
kind: implication
hypotheses: [toronto, cardinality-c]
conclusion: baire
status: lean
lean: TopologyByExample.TorontoCategory.baire_continuum
---
## Statement

Every [Toronto space](../properties/toronto.md) of
[cardinality $\mathfrak c$](../properties/cardinality-c.md) is
[Baire](../properties/baire.md).

## Proof

By König's theorem, $\operatorname{cf}(2^{\aleph_0})>\aleph_0$. Hence the
[uncountable cofinality criterion](toronto-uncountable-cofinality-implies-baire.md)
applies. $\blacksquare$
