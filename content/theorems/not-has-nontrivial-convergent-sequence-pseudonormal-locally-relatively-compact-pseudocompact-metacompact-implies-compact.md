---
name: A compactness criterion for pseudonormal spaces without injective convergent sequences
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, pseudocompact, metacompact, ~has-nontrivial-convergent-sequence]
conclusion: compact
status: lean
lean: TopologyByExample.QuotientPseudoNormal.compact_sequence
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[metacompact](../properties/metacompact.md).
If $X$ has [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
then $X$ is [compact](../properties/compact.md).

## Proof

Any infinite fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) would contain an
injective sequence. This sequence would converge to each point of
the fibre, since every neighbourhood of such a point contains the
entire fibre. Thus the fibres are finite.
The [criterion for countable fibres](pseudonormal-countable-fibres-compact.md)
now gives compactness. $\blacksquare$
