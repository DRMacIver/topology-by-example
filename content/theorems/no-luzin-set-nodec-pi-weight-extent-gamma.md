---
name: 'Without Luzin sets, nodec spaces of countable π-weight and extent are γ-spaces'
kind: implication
hypotheses: [countable-pi-weight, nodec, countable-extent]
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
countable space enumerate the points and for each $n$ choose a member $U_n$
of a given ω-cover containing the first $n$ points. Every point lies
in all but finitely many $U_n$. No proper subset occurs infinitely often,
so the chosen members form an infinite family and hence a γ-cover. Finite spaces have no ω-cover by
proper open sets. $\blacksquare$
