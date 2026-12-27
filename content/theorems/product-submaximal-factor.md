---
name: 'The submaximal property passes from products to factors'
kind: transfer
operator: product
clauses:
  - [~result.submaximal, arg1.submaximal]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.SubmaximalSpace.of_prod
---
## Statement

If $X\times Y$ is [submaximal](../properties/submaximal.md) and $Y$ is nonempty,
then $X$ is submaximal. The same holds with the factors interchanged.

## Proof

For $y\in Y$, the subspace $X\times\{y\}$ is homeomorphic to $X$.
Apply [heredity](subspace-submaximal.md). $\blacksquare$
