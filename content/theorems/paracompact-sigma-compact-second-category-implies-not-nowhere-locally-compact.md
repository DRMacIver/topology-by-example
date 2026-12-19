---
name: A paracompact σ-compact space of second category has a compact set with interior
kind: implication
hypotheses: [paracompact, sigma-compact, second-category]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.not_nowhere_of_paracompact_sigmaCompact
---
## Statement

A [paracompact](../properties/paracompact.md)
[σ-compact](../properties/sigma-compact.md) space of
[second category](../properties/second-category.md) cannot be
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Take a countable cover by compact sets. Their closures are
[compact by paracompactness](paracompact-sigma-relatively-compact-implies-sigma-compact.md).
If all these closures had empty interior, they would form a countable
cover by nowhere dense sets. $\blacksquare$
