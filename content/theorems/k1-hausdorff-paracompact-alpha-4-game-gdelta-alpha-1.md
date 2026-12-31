---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game in paracompact $k_1$-Hausdorff spaces with $G_\delta$ points'
kind: implication
hypotheses: [alpha-4, paracompact, k1-hausdorff, strategically-k-menger, gdelta-points]
conclusion: alpha-1
status: lean
lean: TopologyByExample.AlphaNetwork.game
lean_proof: "@TopologyByExample.AlphaNetwork.game X t h1 h2 h3 h4 (.inl h5)"
---
## Statement

In a [paracompact](../properties/paracompact.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) that is
[strategically $k$-Menger](../properties/strategically-k-menger.md),
[$\alpha_4$](../properties/alpha-4.md) implies
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Every compact subspace is Hausdorff and inherits $G_\delta$ points.
It witnesses its own pointwise countable type, hence is
[first countable](pointwise-countable-type-gdelta-points-first-countable.md).
It therefore has [$\alpha_1$](first-countable-implies-alpha-1.md).
The [compact tests in the game](paracompact-alpha-4-strategic-k-menger-compact-tests.md)
give the result. $\blacksquare$
