---
name: Counting open sets in complementary families
kind: general
concerns:
  properties: [t1, discrete]
status: lean
lean: TopologyByExample.Watson.Complementary.power_bound
---
## Statement

Let $X$ be infinite. A family of pairwise $T_1$-complementary
topologies on $X$ has size at most $2^{|X|}$. Here the members
are [$T_1$](../properties/t1.md), any two generate the
[discrete topology](../properties/discrete.md) together and their
common open sets form the cofinite topology.

## Proof

For each topology other than the cofinite one record a nonempty
open set with infinite complement. All records are different by
the common open set condition. The cofinite topology can occur
at most once, since it does not generate the discrete topology
with itself. Record the empty set for it. $\blacksquare$
