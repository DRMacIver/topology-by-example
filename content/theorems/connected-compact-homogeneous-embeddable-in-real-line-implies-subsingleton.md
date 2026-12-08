---
name: Connected compact homogeneous subspaces of the real line have at most one point
kind: implication
hypotheses:
- connected
- compact
- homogeneous
- embeddable-in-real-line
conclusion: subsingleton
status: lean
lean: TopologyByExample.PolishSpaces.connected_compact_homogeneous_embeddableInRealLine_subsingleton
---
## Statement

Every [connected](../properties/connected.md), [compact](../properties/compact.md), [homogeneous](../properties/homogeneous.md) space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) has [at most one point](../properties/subsingleton.md).

## Proof

If the space had at least two points, its image in $\mathbb{R}$ would be a nondegenerate closed interval $[a, b]$, where removing an endpoint leaves a connected subspace whereas removing an interior point disconnects it, contradicting homogeneity. $\blacksquare$
