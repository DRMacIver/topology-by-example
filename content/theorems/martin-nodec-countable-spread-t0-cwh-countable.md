---
name: 'If $\mathsf{MA}(\aleph_1)$, collectionwise Hausdorff T₀ nodec spaces of countable spread are countable'
kind: implication
hypotheses: [countable-spread, collectionwise-hausdorff, t0, nodec]
conclusion: countable
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.cwh_countable
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) [nodec](../properties/nodec.md) space of
[countable spread](../properties/countable-spread.md) is
[countable](../properties/countable.md).

## Proof

Each of the [countably many indistinguishability classes](martin-nodec-countable-spread-quotient.md)
is a singleton by $T_0$. $\blacksquare$
