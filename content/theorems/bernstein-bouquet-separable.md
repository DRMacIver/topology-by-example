---
name: A separable Bernstein bouquet has countably many branches
kind: transfer
operator: bernstein-bouquet
clauses: [[~result.separable, arg1.countable]]
status: lean
lean: TopologyByExample.BernsteinBouquet.countable_index
---
## Statement

If the [Bernstein bouquet](../operators/bernstein-bouquet.md) $B_\ast(X)$ is
[separable](../properties/separable.md), its index set $X$ is
[countable](../properties/countable.md).

## Proof

For each $i\in X$ the set of functions $f$ with $f(i)\ne p$ is open by
[continuity of evaluation](bernstein-bouquet-metrizable.md). Each such
set is nonempty since $B$ has
[more than one point](../spaces/bernstein-connected-set/cardinality-c.md).
These open sets are pairwise disjoint, so a countable dense set can
meet them all only if $X$ is countable. $\blacksquare$
