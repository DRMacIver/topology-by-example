---
name: A countable compactness criterion for pseudonormal spaces with a countable homeomorphism group
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, pseudocompact, countably-paracompact, countable-homeomorphism-group]
conclusion: countably-compact
status: lean
lean: TopologyByExample.QuotientPseudoNormal.countablyCompact_countable
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[countably paracompact](../properties/countably-paracompact.md).
If $X$ has [a countable homeomorphism group](../properties/countable-homeomorphism-group.md),
then $X$ is [countably compact](../properties/countably-compact.md).

## Proof

Every permutation within one fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) fixes
all open sets. Each fibre is therefore contained in an orbit of the
countable homeomorphism group, so it is countable.
The [criterion for countable fibres](pseudonormal-countable-fibres-countably-compact.md)
now gives countable compactness. $\blacksquare$
