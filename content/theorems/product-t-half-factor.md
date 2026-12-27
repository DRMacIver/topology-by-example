---
name: 'The $T_{1/2}$ property passes from products to factors'
kind: transfer
operator: product
clauses:
  - [~result.t-half, arg1.t-half]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.THalfSpace.of_prod
---
## Statement

If $X\times Y$ is [$T_{1/2}$](../properties/t-half.md) and $Y$ is nonempty,
then $X$ is $T_{1/2}$. The same holds with the factors interchanged.

## Proof

For $y\in Y$, the subspace $X\times\{y\}$ is homeomorphic to $X$.
Apply [heredity](subspace-t-half.md). $\blacksquare$
