---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game in paracompact $k_1$-Hausdorff spaces with countable compact subsets'
kind: implication
hypotheses: [alpha-4, paracompact, k1-hausdorff, strategically-k-menger, compact-sets-countable]
conclusion: alpha-1
status: lean
lean: TopologyByExample.AlphaNetwork.game_small
lean_proof: "@TopologyByExample.AlphaNetwork.game_small X t h1 h2 (.inr h3) h4 h5"
---
## Statement

Let $X$ be a [paracompact](../properties/paracompact.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md)
space in which [compact subsets are countable](../properties/compact-sets-countable.md).
If $X$ has [$\alpha_4$](../properties/alpha-4.md), then it has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Every compact subspace is Hausdorff and countable, hence has
$G_\delta$ points. It witnesses its own pointwise countable type, so
it is [first countable](pointwise-countable-type-gdelta-points-first-countable.md)
and has [$\alpha_1$](first-countable-implies-alpha-1.md).
Apply the [compact tests in the game](paracompact-alpha-4-strategic-k-menger-compact-tests.md).
$\blacksquare$
