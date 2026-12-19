---
name: A compactness criterion for pseudonormal spaces with an abelian homeomorphism group
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, pseudocompact, metacompact, abelian-homeomorphism-group]
conclusion: compact
status: lean
lean: TopologyByExample.QuotientPseudoNormal.compact_abelian
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[metacompact](../properties/metacompact.md).
If $X$ has [an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
then $X$ is [compact](../properties/compact.md).

## Proof

Three distinct points in a fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) would
support two noncommuting transpositions. Both preserve all open sets,
contradicting commutativity. Every fibre thus has at most two points.
The [criterion for countable fibres](pseudonormal-countable-fibres-compact.md)
now gives compactness. $\blacksquare$
