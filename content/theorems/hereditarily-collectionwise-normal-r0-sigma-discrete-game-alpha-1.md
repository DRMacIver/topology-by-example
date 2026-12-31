---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game on hereditarily collectionwise normal $\sigma$-discrete $R_0$ spaces'
kind: implication
hypotheses: [r0, sigma-discrete, hereditarily-collectionwise-normal, alpha-4, strategically-k-menger]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_collectionwise_game_r0
lean_proof: "@TopologyByExample.Alpha.one_of_collectionwise_game_r0 X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be a [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md),
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$R_0$](../properties/r0.md) space.
If $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md), it has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

The Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md),
[hereditarily collectionwise normal](kolmogorov-quotient-hereditarily-collectionwise-normal.md)
and [$\sigma$-discrete](kolmogorov-quotient-sigma-discrete.md).
It inherits [$\alpha_4$](kolmogorov-quotient-alpha-4.md) and
[the winning strategy](kolmogorov-quotient-strategically-k-menger.md).

In this Hausdorff quotient every separable closure has
[countable spread](ccc-hereditarily-collectionwise-normal-implies-countable-spread.md),
so its discrete subspaces are smaller than
[the bounding number](bounding-number-bounds.md). The
[absorption theorem](alpha-4-strategic-k-menger-absorption.md)
supplies the relatively compact sets required by the
[small layer criterion](sigma-discrete-small-layers-alpha-1.md).
Thus the quotient has $\alpha_1$, which
[lifts back](kolmogorov-quotient-alpha-1.md). $\blacksquare$
