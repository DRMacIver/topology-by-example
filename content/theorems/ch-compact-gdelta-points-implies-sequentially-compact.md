---
name: Under CH compact spaces with Gδ points are sequentially compact
kind: implication
hypotheses: [compact, gdelta-points]
conclusion: sequentially-compact
axioms: [ch]
status: lean
lean: TopologyByExample.CompactGDelta.seqCompact_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every
[compact](../properties/compact.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

The space has [cardinality at most the continuum](compact-gdelta-points-implies-cardinality-at-most-c.md).
Under CH it is therefore either
[countable](compact-countable-implies-sequentially-compact.md) or of
[cardinality $\aleph_1$](compact-aleph-one-sequentially-compact.md).
Compactness gives sequential compactness in both cases. $\blacksquare$
