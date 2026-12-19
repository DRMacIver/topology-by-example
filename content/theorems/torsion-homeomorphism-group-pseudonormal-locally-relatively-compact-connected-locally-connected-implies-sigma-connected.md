---
name: A σ-connectedness criterion for pseudonormal spaces with a torsion homeomorphism group
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, connected, locally-connected, torsion-homeomorphism-group]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.QuotientPseudoNormal.sigma_torsion
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[connected](../properties/connected.md) and
[locally connected](../properties/locally-connected.md).
If $X$ has [a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md),
then $X$ is [σ-connected](../properties/sigma-connected.md).

## Proof

An infinite fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) would contain a copy of
$\mathbb Z$ as a set. Shifting that copy by one and fixing all other points
preserves every open set, giving a homeomorphism of infinite order.
Hence all fibres are finite.
The [criterion for countable fibres](pseudonormal-countable-fibres-sigma-connected.md)
now gives σ-connectedness. $\blacksquare$
