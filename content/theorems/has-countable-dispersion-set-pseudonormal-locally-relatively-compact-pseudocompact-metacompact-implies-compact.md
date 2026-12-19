---
name: A compactness criterion for pseudonormal spaces with a countable dispersion set
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, pseudocompact, metacompact, has-countable-dispersion-set]
conclusion: compact
status: lean
lean: TopologyByExample.QuotientPseudoNormal.compact_dispersion
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[metacompact](../properties/metacompact.md).
If $X$ has [a countable dispersion set](../properties/has-countable-dispersion-set.md),
then $X$ is [compact](../properties/compact.md).

## Proof

Each fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) has at most one point outside
the dispersion set, since two distinct indistinguishable points would
form a connected pair there. Hence every fibre is countable.
The [criterion for countable fibres](pseudonormal-countable-fibres-compact.md)
now gives compactness. $\blacksquare$
