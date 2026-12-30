---
name: 'If $\mathsf{MA}(\aleph_1)$, pseudonormal nodec spaces of countable spread are Markov Rothberger'
kind: implication
hypotheses: [countable-spread, pseudonormal, nodec]
conclusion: markov-rothberger
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.pseudo_markov
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [pseudonormal](../properties/pseudonormal.md)
[nodec](../properties/nodec.md) space of
[countable spread](../properties/countable-spread.md) is
[Markov Rothberger](../properties/markov-rothberger.md).

## Proof

By the [selection theorem](martin-nodec-countable-spread-selection.md)
it suffices to cover one class of indistinguishable points per
inning. $\blacksquare$
