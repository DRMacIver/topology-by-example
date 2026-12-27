---
name: Real images of σ-compact Rothberger spaces
kind: implication
hypotheses: [sigma-compact, rothberger]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.of_sigmaCompact_rothberger
---
## Statement

Every [σ-compact](../properties/sigma-compact.md)
[Rothberger](../properties/rothberger.md) space is [functionally countable](../properties/functionally-countable.md).

## Proof

Each real image is metrizable, is a countable union of compact images
and is [Rothberger](rothberger-countable-images.md). The
[metrizable case](metrizable-sigma-compact-rothberger-implies-countable.md)
gives countability. $\blacksquare$
