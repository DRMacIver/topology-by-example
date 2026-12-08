---
name: Homogeneous non-totally-disconnected subspaces of the real line are linearly orderable
kind: implication
hypotheses:
- embeddable-in-real-line
- homogeneous
- ~totally-disconnected
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_linearlyOrderable
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space [embeddable in the real line](../properties/embeddable-in-real-line.md) that is not [totally disconnected](../properties/totally-disconnected.md) is [linearly orderable](../properties/linearly-orderable.md).

## Proof

Every connected component of such a space is an open interval, so the space is a discrete union of copies of $\mathbb{R}$ and carries the lexicographic order topology. $\blacksquare$
