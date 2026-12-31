---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game in hereditarily Lindelöf paracompact $k_1$-Hausdorff spaces'
kind: implication
hypotheses: [alpha-4, paracompact, k1-hausdorff, strategically-k-menger, hereditarily-lindelof]
conclusion: alpha-1
status: lean
lean: TopologyByExample.AlphaNetwork.game
lean_proof: "@TopologyByExample.AlphaNetwork.game X t h1 h2 h3 h4 (.inr h5)"
---
## Statement

Let $X$ be [paracompact](../properties/paracompact.md),
[$k_1$-Hausdorff](../properties/k1-hausdorff.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
and [strategically $k$-Menger](../properties/strategically-k-menger.md).
If $X$ has [$\alpha_4$](../properties/alpha-4.md), then it has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Every compact subspace is Hausdorff and hereditarily Lindelöf, so
it has [$G_\delta$ points](t2-hereditarily-lindelof-implies-gdelta-points.md).
Being its own compact witness at every point, it is therefore
[first countable](pointwise-countable-type-gdelta-points-first-countable.md)
and has [$\alpha_1$](first-countable-implies-alpha-1.md).
Apply the [compact tests in the game](paracompact-alpha-4-strategic-k-menger-compact-tests.md).
$\blacksquare$
