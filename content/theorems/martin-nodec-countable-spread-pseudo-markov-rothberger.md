---
name: 'A Markov Rothberger strategy for pseudonormal nodec spaces of countable spread under Martin''s axiom'
kind: implication
hypotheses: [countable-spread, pseudonormal, nodec]
conclusion: markov-rothberger
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.pseudo_markov
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. Every pseudonormal nodec space
of countable spread is Markov Rothberger.

## Proof

By the [selection theorem](martin-nodec-countable-spread-selection.md)
it suffices to cover one class of indistinguishable points per
inning. $\blacksquare$
