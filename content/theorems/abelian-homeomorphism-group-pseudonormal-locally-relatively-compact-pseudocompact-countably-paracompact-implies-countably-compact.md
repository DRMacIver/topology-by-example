---
name: A countable compactness criterion for pseudonormal spaces with an abelian homeomorphism group
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, pseudocompact, countably-paracompact, abelian-homeomorphism-group]
conclusion: countably-compact
status: lean
lean: TopologyByExample.QuotientPseudoNormal.countablyCompact_abelian
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[countably paracompact](../properties/countably-paracompact.md).
If $X$ has [an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
then $X$ is [countably compact](../properties/countably-compact.md).

## Proof

Three distinct points in a fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) would
support two noncommuting transpositions. Both preserve all open sets,
contradicting commutativity. Every fibre thus has at most two points.
The [criterion for countable fibres](pseudonormal-countable-fibres-countably-compact.md)
now gives countable compactness. $\blacksquare$
