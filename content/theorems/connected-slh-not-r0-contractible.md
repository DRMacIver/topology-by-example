---
name: Connected strongly locally homogeneous spaces failing R₀ are contractible
kind: implication
hypotheses: [strongly-locally-homogeneous, connected, ~r0]
conclusion: contractible
status: lean
lean: TopologyByExample.StrongLocalTree.contractible
---
## Statement

Every [connected](../properties/connected.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space failing [$R_0$](../properties/r0.md) is
[contractible](../properties/contractible.md).

## Proof

The space is [ultraconnected](connected-slh-not-r0-ultraconnected.md)
and, as in the proof of that result, a
[$C$-space](homogeneous-slh-not-r0-c-space.md). Failure of $R_0$ ensures
there is a point $a$. Its [closure is a chain](strong-local-tree-chain.md)
in the specialisation preorder, so the
[contraction using one point closure](c-space-chain-contractible.md)
applies. $\blacksquare$
