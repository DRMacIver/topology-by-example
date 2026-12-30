---
name: 'A Markov Rothberger strategy for collectionwise Hausdorff nodec spaces of countable spread under Martin''s axiom'
kind: implication
hypotheses: [countable-spread, collectionwise-hausdorff, nodec]
conclusion: markov-rothberger
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.cwh_markov
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. Every collectionwise Hausdorff nodec space
of countable spread is Markov Rothberger.

## Proof

By the [selection theorem](martin-nodec-countable-spread-selection.md)
it suffices to cover one class of indistinguishable points per
inning. $\blacksquare$
