---
name: Connected strongly locally homogeneous spaces failing R₀ are ultraconnected
kind: implication
hypotheses: [strongly-locally-homogeneous, connected, ~r0]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.StrongLocalTree.ultraconnected
---
## Statement

Every [connected](../properties/connected.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space failing [$R_0$](../properties/r0.md) is
[ultraconnected](../properties/ultraconnected.md).

## Proof

Strong local homogeneity gives [open homeomorphism orbits](slh-implies-open-orbits.md).
Connectedness then gives [homogeneity](open-orbits-connected-implies-homogeneous.md).
Since $R_0$ fails, the space is therefore a
[$C$-space](homogeneous-slh-not-r0-c-space.md). Its
[point closures are chains](strong-local-tree-chain.md) in the
specialisation preorder. In a connected $C$-space
[this gives ultraconnectedness](c-space-chain-ultraconnected.md). $\blacksquare$
