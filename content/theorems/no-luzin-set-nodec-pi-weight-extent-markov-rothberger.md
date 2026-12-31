---
name: 'Without Luzin sets, nodec spaces of countable π-weight and extent are Markov Rothberger'
kind: implication
hypotheses: [countable-pi-weight, nodec, countable-extent]
conclusion: markov-rothberger
axioms: [~exists-luzin-set]
status: lean
lean: TopologyByExample.NodecObstruction.markov
---
## Statement

Assume [there is no Luzin set](../axioms/exists-luzin-set.md).
Every [nodec](../properties/nodec.md) space of
[countable π-weight](../properties/countable-pi-weight.md)
and [countable extent](../properties/countable-extent.md)
is [Markov Rothberger](../properties/markov-rothberger.md).

## Proof

The [countable Kolmogorov quotient](no-luzin-set-nodec-quotient.md)
is [Markov Rothberger](countable-implies-markov-rothberger.md).
The strategy [lifts to the space](kolmogorov-quotient-markov-rothberger.md).
In each inning it suffices to cover a designated representative
of one class, which covers that whole class. $\blacksquare$
