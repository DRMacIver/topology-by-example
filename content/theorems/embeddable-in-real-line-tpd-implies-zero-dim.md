---
name: Totally path-disconnected subspaces of the real line are zero-dimensional
kind: implication
hypotheses:
- embeddable-in-real-line
- totally-path-disconnected
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_totallyPathDisconnected_zeroDimensional
---
## Statement

Every [totally path-disconnected](../properties/totally-path-disconnected.md) space [embeddable in the real line](../properties/embeddable-in-real-line.md) is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

A totally path-disconnected subspace of $\mathbb{R}$ contains no nondegenerate interval, so its complement in $\mathbb{R}$ is dense and open intervals with endpoints in the complement form a clopen basis. $\blacksquare$
