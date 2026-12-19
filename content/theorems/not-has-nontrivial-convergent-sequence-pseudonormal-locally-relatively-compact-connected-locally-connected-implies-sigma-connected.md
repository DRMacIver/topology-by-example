---
name: A σ-connectedness criterion for pseudonormal spaces without injective convergent sequences
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, connected, locally-connected, ~has-nontrivial-convergent-sequence]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.QuotientPseudoNormal.sigma_sequence
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[connected](../properties/connected.md) and
[locally connected](../properties/locally-connected.md).
If $X$ has [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
then $X$ is [σ-connected](../properties/sigma-connected.md).

## Proof

Any infinite fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) would contain an
injective sequence. This sequence would converge to each point of
the fibre, since every neighbourhood of such a point contains the
entire fibre. Thus the fibres are finite.
The [criterion for countable fibres](pseudonormal-countable-fibres-sigma-connected.md)
now gives σ-connectedness. $\blacksquare$
