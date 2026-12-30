---
name: 'A countable network for R₁ nodec spaces of countable spread under Martin''s axiom'
kind: implication
hypotheses: [countable-spread, r1, nodec]
conclusion: countable-network
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.r1_network
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. Every $R_1$ nodec space
of countable spread has a countable network.

## Proof

Use the [countably many indistinguishability classes](martin-nodec-countable-spread-quotient.md).
The class of any point lies in every neighbourhood of the point. $\blacksquare$
