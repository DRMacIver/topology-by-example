---
name: Compact subspaces of the real line are linearly orderable
kind: implication
hypotheses:
- compact
- embeddable-in-real-line
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.PolishSpaces.compact_embeddableInRealLine_linearlyOrderable
---
## Statement

Every [compact](../properties/compact.md) space [embeddable in the real line](../properties/embeddable-in-real-line.md) is [linearly orderable](../properties/linearly-orderable.md).

## Proof

The inherited order topology on a compact subspace of $\mathbb{R}$ is Hausdorff and coarser than the subspace topology, so compactness forces the two topologies to coincide. $\blacksquare$
