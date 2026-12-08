---
name: Compact countable dense homogeneous subspaces of the real line are zero-dimensional
kind: implication
hypotheses:
- compact
- embeddable-in-real-line
- countable-dense-homogeneous
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.compact_embeddableInRealLine_cdh_zeroDimensional
---
## Statement

Every [compact](../properties/compact.md), [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space [embeddable in the real line](../properties/embeddable-in-real-line.md) is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Such a space is compact and totally disconnected, hence zero-dimensional. $\blacksquare$
