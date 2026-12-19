---
name: A compactness criterion for pseudonormal spaces with a countable homeomorphism group
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, pseudocompact, metacompact, countable-homeomorphism-group]
conclusion: compact
status: lean
lean: TopologyByExample.QuotientPseudoNormal.compact_countable
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[metacompact](../properties/metacompact.md).
If $X$ has [a countable homeomorphism group](../properties/countable-homeomorphism-group.md),
then $X$ is [compact](../properties/compact.md).

## Proof

Every permutation within one fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) fixes
all open sets. Each fibre is therefore contained in an orbit of the
countable homeomorphism group, so it is countable.
The [criterion for countable fibres](pseudonormal-countable-fibres-compact.md)
now gives compactness. $\blacksquare$
