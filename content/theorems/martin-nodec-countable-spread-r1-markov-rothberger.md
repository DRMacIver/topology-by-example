---
name: 'A Markov Rothberger strategy for R₁ nodec spaces of countable spread under Martin''s axiom'
kind: implication
hypotheses: [countable-spread, r1, nodec]
conclusion: markov-rothberger
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.r1_markov
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. Every $R_1$ nodec space
of countable spread is Markov Rothberger.

## Proof

By the [selection theorem](martin-nodec-countable-spread-selection.md)
it suffices to cover one class of indistinguishable points per
inning. $\blacksquare$
