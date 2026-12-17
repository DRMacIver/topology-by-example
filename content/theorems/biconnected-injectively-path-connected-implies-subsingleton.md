---
name: Injectively path connected biconnected spaces have at most one point
kind: implication
hypotheses: [biconnected, injectively-path-connected]
conclusion: subsingleton
status: lean
lean: TopologyByExample.BiconnectedSpace.subsingleton_of_injectivelyPathConnectedSpace
cross_ids:
  pi-base: [T000094]
---
## Statement

An [injectively path connected](../properties/injectively-path-connected.md) [biconnected](../properties/biconnected.md)
space has [at most one point](../properties/subsingleton.md).

## Proof

An injective path between two distinct points would send the subintervals
$[0,1/3]$ and $[2/3,1]$ to disjoint connected sets each containing at least two
points. This [contradicts biconnectedness](disjoint-connected-subsets-of-biconnected.md).
$\blacksquare$
