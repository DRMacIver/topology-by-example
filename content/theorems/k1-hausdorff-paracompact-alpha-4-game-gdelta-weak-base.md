---
name: 'Countable weak bases in sequential paracompact $k_1$-Hausdorff spaces from the $k$-Menger game'
kind: implication
hypotheses: [alpha-4, paracompact, k1-hausdorff, sequential, strategically-k-menger, gdelta-points]
conclusion: weakly-first-countable
status: lean
lean: TopologyByExample.AlphaNetwork.weak_points
lean_proof: "@TopologyByExample.AlphaNetwork.weak_points X t h1 h2 h3 h4 h5 h6"
---
## Statement

Suppose $X$ is [sequential](../properties/sequential.md),
[paracompact](../properties/paracompact.md),
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) and
[strategically $k$-Menger](../properties/strategically-k-menger.md).
If $X$ has [$\alpha_4$](../properties/alpha-4.md) and
[$G_\delta$ points](../properties/gdelta-points.md), then it is
[weakly first countable](../properties/weakly-first-countable.md).

## Proof

Each compact subspace is Hausdorff with $G_\delta$ points, hence is
[first countable](pointwise-countable-type-gdelta-points-first-countable.md).

At each $x$ take the set $V$ given by
[absorption in the game](alpha-4-strategic-k-menger-absorption.md).
Paracompactness makes $\overline V$ compact, as in the
[compact test argument](paracompact-alpha-4-strategic-k-menger-compact-tests.md).
Since $\overline V$ still absorbs convergence, the
[weak base criterion](compact-absorbing-weak-base.md) applies.
$\blacksquare$
