---
name: Baire hyperconnected countable-dimensional T₁ spaces have at most one point
kind: implication
hypotheses: [baire, hyperconnected, countable-dimensional, t1]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_baire_preirreducible_t1_countableDimensional
---
## Statement

Every [Baire](../properties/baire.md)
[hyperconnected](../properties/hyperconnected.md)
[countable-dimensional](../properties/countable-dimensional.md)
[T₁](../properties/t1.md) space has
[at most one point](../properties/subsingleton.md).

## Proof

If nonempty, the space has a
[dense singleton](baire-hyperconnected-countable-dimensional-dense-singleton.md).
This singleton is closed by the T₁ axiom and so equals the whole space.
$\blacksquare$
