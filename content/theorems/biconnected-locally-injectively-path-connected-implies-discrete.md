---
name: Locally injectively path connected biconnected spaces are discrete
kind: implication
hypotheses: [biconnected, locally-injectively-path-connected]
conclusion: discrete
status: lean
lean: TopologyByExample.BiconnectedSpace.discreteTopology_of_locallyInjectivelyPathConnectedSpace
cross_ids:
  pi-base: [T000702]
---
## Statement

A [locally injectively path connected](../properties/locally-injectively-path-connected.md)
[biconnected](../properties/biconnected.md) space is [discrete](../properties/discrete.md).

## Proof

Each point $x$ has an open injectively path connected neighbourhood $V$. If $V$ contained
another point, there would be an injective path between the two in $V$ and hence
in the whole space. The images of $[0,1/3]$ and $[2/3,1]$ would then be disjoint
connected sets with at least two points each, [contradicting
biconnectedness](disjoint-connected-subsets-of-biconnected.md). Thus
$V=\{x\}$ and every singleton is open. $\blacksquare$
