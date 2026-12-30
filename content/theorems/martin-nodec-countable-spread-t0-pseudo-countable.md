---
name: 'Countability for pseudonormal T₀ nodec spaces of countable spread under Martin''s axiom'
kind: implication
hypotheses: [countable-spread, t0, pseudonormal, nodec]
conclusion: countable
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.pseudo_countable
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. Every pseudonormal $T_0$ nodec space
of countable spread is countable.

## Proof

Each of the [countably many indistinguishability classes](martin-nodec-countable-spread-quotient.md)
is a singleton by $T_0$. $\blacksquare$
