---
name: Biconnected Toronto spaces are finite
kind: implication
hypotheses:
- biconnected
- toronto
conclusion: finite
status: lean
lean: TopologyByExample.BiconnectedSpace.finite_of_torontoSpace
---
## Statement

Every [biconnected](../properties/biconnected.md) [Toronto](../properties/toronto.md) space is
[finite](../properties/finite.md).

## Proof

Suppose $X$ is infinite. Since $|X| + |X| = |X|$, the set $X$ is the disjoint union of two
subsets $A$ and $B$, each of cardinality $|X|$. Since $X$ is Toronto, each of $A$ and $B$ is
homeomorphic to $X$. So both are connected, and both are infinite, so each has at least two
points. This partition of $X$ into two nondegenerate connected sets contradicts
biconnectedness. $\blacksquare$
