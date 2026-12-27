---
name: 'Restrictions on the factors of a nodec product'
kind: transfer
operator: product
clauses:
  - [~result.nodec, arg1.discrete, arg2.partition-topology]
exchange: true
status: lean
lean: TopologyByExample.NodecSpace.product_constraint
---
## Statement

If $X\times Y$ is [nodec](../properties/nodec.md), then $X$ is
[discrete](../properties/discrete.md) or $Y$ has a
[partition topology](../properties/partition-topology.md).
The same holds with the factors interchanged.

## Proof

If $\{y\}$ is nowhere dense in $Y$, then $X\times\{y\}$ is nowhere
dense in the product, so every subset of this copy of $X$ is closed.
Thus $X$ is discrete.

Otherwise the closure of every singleton $\{y\}$ has nonempty interior.
This interior meets $\{y\}$, so the closure is a neighbourhood of $y$.
For an open set $U\subseteq Y$ and $y\notin U$, this neighbourhood lies
in the closed set $Y\setminus U$. Hence $Y\setminus U$ is open and $U$
is closed, as required. $\blacksquare$
