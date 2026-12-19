---
name: A countable compactness criterion for pseudonormal spaces with a countable dispersion set
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, pseudocompact, countably-paracompact, has-countable-dispersion-set]
conclusion: countably-compact
status: lean
lean: TopologyByExample.QuotientPseudoNormal.countablyCompact_dispersion
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[countably paracompact](../properties/countably-paracompact.md).
If $X$ has [a countable dispersion set](../properties/has-countable-dispersion-set.md),
then $X$ is [countably compact](../properties/countably-compact.md).

## Proof

Each fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) has at most one point outside
the dispersion set, since two distinct indistinguishable points would
form a connected pair there. Hence every fibre is countable.
The [criterion for countable fibres](pseudonormal-countable-fibres-countably-compact.md)
now gives countable compactness. $\blacksquare$
