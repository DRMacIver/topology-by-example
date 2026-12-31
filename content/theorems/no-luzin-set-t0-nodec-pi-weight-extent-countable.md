---
name: 'Without Luzin sets, T₀ nodec spaces of countable π-weight and extent are countable'
kind: implication
hypotheses: [countable-pi-weight, t0, nodec, countable-extent]
conclusion: countable
axioms: [~exists-luzin-set]
status: lean
lean: TopologyByExample.NodecObstruction.t0_countable
---
## Statement

Assume [there is no Luzin set](../axioms/exists-luzin-set.md).
Every [nodec](../properties/nodec.md) space of
[countable π-weight](../properties/countable-pi-weight.md)
and [countable extent](../properties/countable-extent.md)
which is $T_0$ is countable.

## Proof

The [Kolmogorov quotient is countable](no-luzin-set-nodec-quotient.md),
and each class of indistinguishable points is a singleton. $\blacksquare$
