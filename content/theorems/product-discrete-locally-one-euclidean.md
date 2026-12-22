---
name: Products of discrete and locally 1-Euclidean spaces are locally 1-Euclidean
kind: transfer
operator: product
clauses:
  - [~arg1.discrete, ~arg2.locally-one-euclidean, result.locally-one-euclidean]
status: lean
lean: TopologyByExample.LocalModels.Charts.discrete_prod
lean_proof: fun hd hc ↦ @TopologyByExample.LocalModels.Charts.discrete_prod X Y _ _ ℝ _ hd hc
---
## Statement

If $X$ is [discrete](../properties/discrete.md) and $Y$ is
[locally 1-Euclidean](../properties/locally-one-euclidean.md),
then $X\times Y$ is locally 1-Euclidean.

## Proof

For $(x,y)\in X\times Y$, take an open neighbourhood $V$ of $y$
homeomorphic to an open interval. The set $\{x\}\times V$ is open
in the product and projects homeomorphically onto $V$. $\blacksquare$
