---
name: The countable chain condition for absolute neighbourhood retracts for normal spaces
kind: general
concerns: {properties: [normal, t1, countable-chain-condition]}
status: lean
lean: TopologyByExample.IsNormalANR.ccc
---
## Statement

Every [absolute neighbourhood retract for normal spaces](normal-anr-extensor.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Embed such a space $Y$ in the cube $K=[0,1]^{C(Y,[0,1])}$ by
evaluation. This is an embedding since $Y$ is
[normal](../properties/normal.md) and [T₁](../properties/t1.md).
Given two disjoint closed sets of $Y$, a single Urysohn function
separates them, so their images have disjoint open neighbourhoods
in $K$.

Take a [left inverse](normal-anr-left-inverse.md) $f:K\to Y$
continuous at every point of the embedded copy. For every nonempty
open $U\subseteq Y$ the set $\operatorname{int}(f^{-1}(U))$
contains the image of $U$ and hence is nonempty. Pairwise disjoint
open sets give pairwise disjoint open sets in $K$. The cube has
the [countable chain condition](products-separable-spaces-countable-chain-condition.md),
which proves the result. $\blacksquare$
