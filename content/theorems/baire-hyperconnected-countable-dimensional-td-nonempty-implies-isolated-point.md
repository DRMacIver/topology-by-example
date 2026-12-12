---
name: 'An isolated point in Baire hyperconnected countable-dimensional $T_D$ spaces'
kind: implication
hypotheses: [baire, hyperconnected, countable-dimensional, t-d]
conditions: [nonempty]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.isolated_of_baire_preirreducible_td_countableDimensional
---
## Statement

Every nonempty [Baire](../properties/baire.md)
[hyperconnected](../properties/hyperconnected.md)
[countable-dimensional](../properties/countable-dimensional.md)
[$T_D$](../properties/t-d.md) space has an
[isolated point](../properties/has-isolated-point.md).

## Proof

Write a [dense singleton](baire-hyperconnected-countable-dimensional-dense-singleton.md)
as the intersection of an open set and a closed set, using $T_D$.
By density the closed set is the whole space. Thus the singleton is
open. $\blacksquare$
