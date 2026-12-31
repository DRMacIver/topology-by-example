---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game under hereditary collectionwise normality'
kind: implication
hypotheses: [hereditarily-collectionwise-normal, t1, sigma-discrete, alpha-4, strategically-k-menger]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_collectionwise_game
lean_proof: "@TopologyByExample.Alpha.one_of_collectionwise_game X t h1 h2 h3 h4 h5"
---
## Statement

Every [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space that is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md) also has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

The space is [completely normal](hereditarily-collectionwise-normal-implies-completely-normal.md)
and $T_1$, hence Hausdorff. The closure of any countable set has the
countable chain condition by separability. It inherits hereditary
collectionwise normality, so it has
[countable spread](ccc-hereditarily-collectionwise-normal-implies-countable-spread.md).
Its discrete subspaces are therefore smaller than
[the bounding number](bounding-number-bounds.md).

At each point the [winning strategy and $\alpha_4$](alpha-4-strategic-k-menger-absorption.md)
give a relatively compact set containing almost all of every set
converging to that point. The
[criterion for $\alpha_1$](sigma-discrete-small-layers-alpha-1.md)
applies. $\blacksquare$
