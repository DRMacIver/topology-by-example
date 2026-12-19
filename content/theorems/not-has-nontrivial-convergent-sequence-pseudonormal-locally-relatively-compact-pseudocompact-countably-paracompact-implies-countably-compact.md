---
name: A countable compactness criterion for pseudonormal spaces without injective convergent sequences
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, pseudocompact, countably-paracompact, ~has-nontrivial-convergent-sequence]
conclusion: countably-compact
status: lean
lean: TopologyByExample.QuotientPseudoNormal.countablyCompact_sequence
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[countably paracompact](../properties/countably-paracompact.md).
If $X$ has [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
then $X$ is [countably compact](../properties/countably-compact.md).

## Proof

Any infinite fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) would contain an
injective sequence. This sequence would converge to each point of
the fibre, since every neighbourhood of such a point contains the
entire fibre. Thus the fibres are finite.
The [criterion for countable fibres](pseudonormal-countable-fibres-countably-compact.md)
now gives countable compactness. $\blacksquare$
