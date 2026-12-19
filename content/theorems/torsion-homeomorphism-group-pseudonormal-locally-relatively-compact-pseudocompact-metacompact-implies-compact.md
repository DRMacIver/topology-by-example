---
name: A compactness criterion for pseudonormal spaces with a torsion homeomorphism group
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, pseudocompact, metacompact, torsion-homeomorphism-group]
conclusion: compact
status: lean
lean: TopologyByExample.QuotientPseudoNormal.compact_torsion
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[metacompact](../properties/metacompact.md).
If $X$ has [a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md),
then $X$ is [compact](../properties/compact.md).

## Proof

An infinite fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) would contain a copy of
$\mathbb Z$ as a set. Shifting that copy by one and fixing all other points
preserves every open set, giving a homeomorphism of infinite order.
Hence all fibres are finite.
The [criterion for countable fibres](pseudonormal-countable-fibres-compact.md)
now gives compactness. $\blacksquare$
