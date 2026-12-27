---
name: "Strong zero dimensionality descends from a private co-countable extension"
kind: transfer
operator: private-cocountable-extension
clauses:
  - [~result.strongly-zero-dimensional, arg1.strongly-zero-dimensional]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.stronglyZeroDimensional_left
---
## Statement

If the [private co-countable extension](../operators/private-cocountable-extension.md)
of $X$ by $N$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md),
then $X$ is strongly zero-dimensional.

## Proof

Projection to the original points is continuous and restricts
to the identity on $X$. Thus $X$ is a
[retract](strong-zero-dimensionality-retracts.md) and inherits
strong zero dimensionality. $\blacksquare$
