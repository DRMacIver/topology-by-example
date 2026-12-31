---
name: 'Subparacompactness of $\sigma$-compact $R_1$ spaces'
kind: implication
hypotheses: [r1, sigma-compact]
conclusion: subparacompact
status: lean
lean: TopologyByExample.QuotientSelection.subparacompact
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md)
[$R_1$](../properties/r1.md) space is
[subparacompact](../properties/subparacompact.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[Hausdorff](kolmogorov-quotient-r1.md) and
[$\sigma$-compact](kolmogorov-quotient-sigma-compact.md). It has a
[KC square](t2-implies-kc-square.md) and therefore is
[subparacompact](kc-square-sigma-compact-subparacompact.md).
[Subparacompactness lifts](kolmogorov-quotient-subparacompact.md) to
the original space. $\blacksquare$
