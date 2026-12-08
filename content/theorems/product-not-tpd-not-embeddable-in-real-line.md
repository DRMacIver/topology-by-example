---
name: Product of two spaces with nonconstant paths does not embed in the real line
kind: transfer
operator: product
clauses:
- - arg1.totally-path-disconnected
  - arg2.totally-path-disconnected
  - ~result.embeddable-in-real-line
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.prod_not_embeddableInRealLine_of_not_tpd
lean_proof: fun h ↦ (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_embeddableInRealLine_of_not_tpd hX hY h
---
## Statement

If $X$ and $Y$ are nonempty and neither is [totally path-disconnected](../properties/totally-path-disconnected.md), then $X \times Y$ is not [embeddable in the real line](../properties/embeddable-in-real-line.md).

## Proof

The product of two nondegenerate path-connected subsets remains connected after deleting any single point, whereas deleting an interior point of a connected subspace of $\mathbb{R}$ disconnects it. $\blacksquare$
