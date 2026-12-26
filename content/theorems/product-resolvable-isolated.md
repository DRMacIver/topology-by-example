---
name: 'An isolated point in one factor detects resolvability of the other'
kind: transfer
operator: product
clauses:
  - [~result.resolvable, ~arg2.has-isolated-point, arg1.resolvable]
exchange: true
status: lean
lean: TopologyByExample.ResolvableSpace.of_prod
---
## Statement

If $X\times Y$ is [resolvable](../properties/resolvable.md) and $Y$ has
an [isolated point](../properties/has-isolated-point.md), then $X$ is
resolvable. The same holds with the factors interchanged.

## Proof

For an isolated point $y\in Y$ the copy $X\times\{y\}$ of $X$ is open
in the product. Two disjoint dense sets in the product restrict to two
disjoint dense sets in this copy. $\blacksquare$
