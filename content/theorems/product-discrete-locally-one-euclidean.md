---
name: Products of discrete and locally 1-Euclidean spaces are locally 1-Euclidean
kind: transfer
operator: product
clauses:
  - [~arg1.discrete, ~arg2.locally-one-euclidean, result.locally-one-euclidean]
exchange: true
status: lean
lean: TopologyByExample.LocalModels.Charts.discrete_prod
lean_proof: fun hd hc ↦ @TopologyByExample.LocalModels.Charts.discrete_prod X Y _ _ ℝ _ hd hc
---
## Statement

If $X$ is [discrete](../properties/discrete.md) and $Y$ is
[locally 1-Euclidean](../properties/locally-one-euclidean.md),
then $X\times Y$ is locally 1-Euclidean.

The same holds with the two factors exchanged.

## Proof

For $(x,y)\in X\times Y$, take an open neighbourhood $V$ of $y$
homeomorphic to an open interval. The set $\{x\}\times V$ is open
in the product and projects homeomorphically onto $V$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
