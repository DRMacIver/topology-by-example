---
name: A compact neighbourhood from second category and a $k$-Menger strategy in semiregular pseudoradial spaces of size $\aleph_1$
kind: implication
hypotheses: [semiregular, pseudoradial, second-category, cardinality-aleph-one, strategically-k-menger]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.not_nowhere_of_secondCategory_alephOne_pseudoradial
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.not_nowhere_of_secondCategory_alephOne_pseudoradial X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be a [semiregular](../properties/semiregular.md)
[pseudoradial](../properties/pseudoradial.md) space
of [second category](../properties/second-category.md).
Suppose $X$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
and is [strategically $k$-Menger](../properties/strategically-k-menger.md).
Then $X$ is not [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

The space is
[strategically Menger](strategically-k-menger-implies-strategically-menger.md),
so some point has a
[countable local $\pi$-base](second-category-semiregular-local-pi-base.md).
This gives a [compact neighbourhood](strategic-k-menger-local-pi-compact.md)
somewhere in $X$. $\blacksquare$
