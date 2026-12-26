---
name: 'A nodec space times a discrete space is nodec'
kind: transfer
operator: product
clauses:
  - [~arg1.nodec, ~arg2.discrete, result.nodec]
exchange: true
status: lean
lean: TopologyByExample.NodecSpace.prod_discrete
---
## Statement

If $X$ is [nodec](../properties/nodec.md) and $Y$ is
[discrete](../properties/discrete.md), then $X\times Y$ is nodec.
The same holds with the factors interchanged.

## Proof

The product is a disjoint union of open and closed copies $X\times\{y\}$
of $X$ for $y\in Y$. A nowhere dense set restricts to a nowhere dense set on each open copy.
These intersections are closed in their copies by the nodec hypothesis,
so the whole set is closed. $\blacksquare$
