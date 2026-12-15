---
name: Ultranormal spaces are weakly infinite-dimensional
kind: implication
hypotheses: [ultranormal]
conclusion: weakly-infinite-dimensional
status: lean
lean: TopologyByExample.SatV3.weaklyInfiniteDimensional_of_ultranormal
---
## Statement

Every [ultranormal](../properties/ultranormal.md) space is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).

## Proof

Let $(A_n, B_n)$ be a sequence of pairs of disjoint closed sets. By ultranormality, choose for each $n$ a clopen set $U_n$ with $A_n \subseteq U_n$ and $B_n \subseteq X \setminus U_n$. Then $X$ is the union of the disjoint open sets $U_n$ and $X \setminus U_n$, so the empty set is a partition between $A_n$ and $B_n$. The empty partitions have empty intersection. $\blacksquare$
