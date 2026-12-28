---
name: Countable-dimensional completely Baire spaces are quasi-sober
kind: implication
hypotheses: [completely-baire, countable-dimensional]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.CompletelyBaire.quasiSober_of_countableDimensional
---
## Statement

Every [completely Baire](../properties/completely-baire.md)
[countable-dimensional](../properties/countable-dimensional.md) space
is [quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be an irreducible closed set. It is Baire by hypothesis
and [countable-dimensional by heredity](subspace-countable-dimensional.md).
It is also nonempty and hyperconnected, so it has a
[dense singleton](baire-hyperconnected-countable-dimensional-dense-singleton.md).
The closure of that singleton in the ambient space is exactly $F$. $\blacksquare$
