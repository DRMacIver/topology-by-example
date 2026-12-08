---
name: Nowhere locally compact subspaces of the real line are zero-dimensional
kind: implication
hypotheses:
- embeddable-in-real-line
- nowhere-locally-compact
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional
---
## Statement

Every [nowhere locally compact](../properties/nowhere-locally-compact.md) space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

If the image in $\mathbb{R}$ contained any nondegenerate interval, any point in its interior would possess a compact closed subinterval neighbourhood, contradicting nowhere local compactness. Hence the complement of the image is dense in $\mathbb{R}$, so open intervals with endpoints outside the image form a clopen basis. $\blacksquare$
