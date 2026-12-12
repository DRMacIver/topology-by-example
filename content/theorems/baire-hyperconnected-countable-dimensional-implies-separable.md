---
name: Baire hyperconnected countable-dimensional spaces are separable
kind: implication
hypotheses: [baire, hyperconnected, countable-dimensional]
conclusion: separable
status: lean
lean: TopologyByExample.separable_of_baire_preirreducible_countableDimensional
---
## Statement

Every [Baire](../properties/baire.md)
[hyperconnected](../properties/hyperconnected.md)
[countable-dimensional](../properties/countable-dimensional.md) space
is [separable](../properties/separable.md).

## Proof

The empty space is separable. Otherwise there is a
[dense singleton](baire-hyperconnected-countable-dimensional-dense-singleton.md),
which is countable. $\blacksquare$
