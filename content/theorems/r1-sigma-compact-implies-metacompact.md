---
name: σ-compact R₁ spaces are metacompact
kind: implication
hypotheses: [r1, sigma-compact]
conclusion: metacompact
status: lean
lean: TopologyByExample.QuotientCoverTests.metacompact
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [R₁](../properties/r1.md)
space is [metacompact](../properties/metacompact.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[Hausdorff](kolmogorov-quotient-r1.md) and
[σ-compact](kolmogorov-quotient-sigma-compact.md).
Hence it is [metacompact](sigma-compact-t2-implies-metacompact.md).
[Metacompactness passes back](kolmogorov-quotient-metacompact.md)
to the original space by pulling back point-finite open refinements.
$\blacksquare$
