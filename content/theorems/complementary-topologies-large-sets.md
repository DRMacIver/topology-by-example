---
name: The complementary width of large sets
kind: general
concerns:
  properties: [t1, discrete]
status: lean
lean: TopologyByExample.Watson.large_spectrum
---
## Statement

Suppose $|X|\ge 2^{\mathfrak c}$. There is a family of
[pairwise $T_1$-complementary topologies](complementary-topologies-power.md)
on $X$ indexed by $I$ exactly when $|I|\le |X|$.

## Proof

Combine the [trace bound](complementary-topologies-traces.md)
with the [tree construction](complementary-topologies-tree.md). $\blacksquare$
