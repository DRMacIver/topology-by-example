---
name: 'The nodec property passes from products to factors'
kind: transfer
operator: product
clauses:
  - [~result.nodec, arg1.nodec]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.NodecSpace.of_prod
---
## Statement

If $X\times Y$ is [nodec](../properties/nodec.md) and $Y$ is nonempty,
then $X$ is nodec. The same holds with the factors interchanged.

## Proof

For $y\in Y$, the subspace $X\times\{y\}$ is homeomorphic to $X$.
Apply [heredity](subspace-nodec.md). $\blacksquare$
