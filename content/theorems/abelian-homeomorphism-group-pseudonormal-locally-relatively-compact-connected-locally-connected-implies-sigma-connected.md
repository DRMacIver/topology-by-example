---
name: A σ-connectedness criterion for pseudonormal spaces with an abelian homeomorphism group
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, connected, locally-connected, abelian-homeomorphism-group]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.QuotientPseudoNormal.sigma_abelian
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[connected](../properties/connected.md) and
[locally connected](../properties/locally-connected.md).
If $X$ has [an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
then $X$ is [σ-connected](../properties/sigma-connected.md).

## Proof

Three distinct points in a fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) would
support two noncommuting transpositions. Both preserve all open sets,
contradicting commutativity. Every fibre thus has at most two points.
The [criterion for countable fibres](pseudonormal-countable-fibres-sigma-connected.md)
now gives σ-connectedness. $\blacksquare$
