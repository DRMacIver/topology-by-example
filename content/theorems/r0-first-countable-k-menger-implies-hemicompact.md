---
name: First-countable R₀ k-Menger spaces are hemicompact
kind: implication
hypotheses: [r0, first-countable, k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.QuotientCoverTests.hemicompact
---
## Statement

Every [first-countable](../properties/first-countable.md)
[R₀](../properties/r0.md) [$k$-Menger](../properties/k-menger.md)
space is [hemicompact](../properties/hemicompact.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[T₁](kolmogorov-quotient-r0.md), [first countable](kolmogorov-quotient-first-countable.md)
and [$k$-Menger](kolmogorov-quotient-k-menger.md).
It is therefore [hemicompact](t1-first-countable-k-menger-implies-hemicompact.md).
[Hemicompactness passes back](kolmogorov-quotient-hemicompact.md)
to the original space. $\blacksquare$
