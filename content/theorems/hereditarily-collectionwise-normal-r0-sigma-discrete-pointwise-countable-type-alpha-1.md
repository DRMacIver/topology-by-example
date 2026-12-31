---
name: 'Hereditarily collectionwise normal $\sigma$-discrete $R_0$ spaces of pointwise countable type have $\alpha_1$'
kind: implication
hypotheses: [r0, sigma-discrete, hereditarily-collectionwise-normal, pointwise-countable-type]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_collectionwise_type
lean_proof: "@TopologyByExample.Alpha.one_of_collectionwise_type X t h1 h2 h3 h4"
---
## Statement

Every [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md),
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$R_0$](../properties/r0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md),
[hereditarily collectionwise normal](kolmogorov-quotient-hereditarily-collectionwise-normal.md),
[$\sigma$-discrete](kolmogorov-quotient-sigma-discrete.md) and of
[pointwise countable type](kolmogorov-quotient-pointwise-countable-type.md).
Since [$\alpha_1$ lifts back](kolmogorov-quotient-alpha-1.md), the
[compact subspace test](pointwise-countable-type-compact-alpha-test.md)
reduces the problem to compact subspaces of the quotient.

Each is Hausdorff and $\sigma$-discrete. The closure there of any
countable set is separable and hereditarily collectionwise normal,
so has [countable spread](ccc-hereditarily-collectionwise-normal-implies-countable-spread.md).
In particular its discrete subspaces have size less than
[the bounding number](bounding-number-bounds.md). Apply the
[small layer criterion](sigma-discrete-small-layers-alpha-1.md),
taking the whole compact subspace as the relatively compact set
at every point. $\blacksquare$
