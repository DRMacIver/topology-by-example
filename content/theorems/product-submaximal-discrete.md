---
name: 'A submaximal space times a discrete space is submaximal'
kind: transfer
operator: product
clauses:
  - [~arg1.submaximal, ~arg2.discrete, result.submaximal]
exchange: true
status: lean
lean: TopologyByExample.SubmaximalSpace.prod_discrete
---
## Statement

If $X$ is [submaximal](../properties/submaximal.md) and $Y$ is
[discrete](../properties/discrete.md), then $X\times Y$ is submaximal.
The same holds with the factors interchanged.

## Proof

The product is a disjoint union of open and closed copies $X\times\{y\}$
of $X$ for $y\in Y$. A dense set restricts to a dense set on each open copy, so by
submaximality all the intersections are open. Their union is open. $\blacksquare$
