---
name: A paracompact weakly locally compact space is locally relatively compact
kind: implication
hypotheses: [paracompact, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.locallyRelativelyCompact_of_paracompact_weaklyLocallyCompact
---
## Statement

Every [paracompact](../properties/paracompact.md)
[weakly locally compact](../properties/weakly-locally-compact.md) space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Choose a compact neighbourhood $K$ of a given point. Every open cover
of the space has a finite subfamily covering $K$. Hence
[$\overline K$ is compact](paracompact-sigma-relatively-compact-implies-sigma-compact.md)
by the locally finite refinement argument. This gives a closed compact
neighbourhood of the point. $\blacksquare$
