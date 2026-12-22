---
name: A countable compactness criterion for pseudonormal spaces with a torsion homeomorphism group
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, pseudocompact, countably-paracompact, torsion-homeomorphism-group]
conclusion: countably-compact
status: lean
lean: TopologyByExample.QuotientPseudoNormal.countablyCompact_torsion
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[countably paracompact](../properties/countably-paracompact.md).
If $X$ has [a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md),
then $X$ is [countably compact](../properties/countably-compact.md).

## Proof

An infinite fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) would contain a copy of
$\mathbb Z$ as a set. Shifting that copy by one and fixing all other points
preserves every open set, giving a homeomorphism of infinite order.
Hence all fibres are finite.
The [criterion for countable fibres](pseudonormal-countable-fibres-countably-compact.md)
now gives countable compactness. $\blacksquare$
