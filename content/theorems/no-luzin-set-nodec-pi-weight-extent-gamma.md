---
name: 'Without Luzin sets, nodec spaces of countable π-weight and extent are γ-spaces'
kind: implication
hypotheses: [nodec, countable-pi-weight, countable-extent]
conclusion: gamma-space
axioms: [~exists-luzin-set]
status: lean
lean: TopologyByExample.NodecObstruction.gamma
---
## Statement

Assume [there is no Luzin set](../axioms/exists-luzin-set.md).
Every [nodec](../properties/nodec.md) space of
[countable π-weight](../properties/countable-pi-weight.md)
and [countable extent](../properties/countable-extent.md)
has the [Gerlits–Nagy γ property](../properties/gamma-space.md).

## Proof

The property [passes back from the Kolmogorov quotient](kolmogorov-quotient-gamma-space.md),
which [is countable](no-luzin-set-nodec-quotient.md). In an infinite
countable space enumerate the points and from the $n$th ω-cover
choose a member containing the first $n$ points. Every point lies
in all but finitely many choices. Finite spaces have no ω-cover by
proper open sets. $\blacksquare$
