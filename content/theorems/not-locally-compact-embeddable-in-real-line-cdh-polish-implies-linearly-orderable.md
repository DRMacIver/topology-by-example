---
name: Non-locally-compact countable dense homogeneous Polish subspaces of the real line are linearly orderable
kind: implication
hypotheses:
- completely-metrizable
- embeddable-in-real-line
- countable-dense-homogeneous
- ~locally-compact
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.PolishSpaces.not_locallyCompact_embeddableInRealLine_cdh_polish_linearlyOrderable
---
## Statement

Every [completely metrizable](../properties/completely-metrizable.md), [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space [embeddable in the real line](../properties/embeddable-in-real-line.md) that is not [locally compact](../properties/locally-compact.md) is [linearly orderable](../properties/linearly-orderable.md).

## Proof

By countable dense homogeneity, the locally compact locus is clopen and no nondegenerate component has endpoints; the remaining non-locally-compact clopen part is zero-dimensional and hence orderable, giving a compatible linear order on the whole space. $\blacksquare$
