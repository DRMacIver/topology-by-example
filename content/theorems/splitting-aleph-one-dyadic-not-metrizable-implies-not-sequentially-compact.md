---
name: 'If $\mathfrak s=\aleph_1$, nonmetrizable dyadic compacta are not sequentially compact'
kind: implication
hypotheses: [dyadic, ~metrizable]
conclusion: ~sequentially-compact
axioms: [splitting-number-aleph-one]
status: lean
lean: TopologyByExample.CompactHausdorff.not_seqCompactSpace_of_dyadic_of_splittingNumber_eq
lean_proof: "TopologyByExample.CompactHausdorff.not_seqCompactSpace_of_dyadic_of_splittingNumber_eq a1 h2"
---
## Statement

Assume that [the splitting number is $\aleph_1$](../axioms/splitting-number-aleph-one.md). No [dyadic](../properties/dyadic.md) space that is not [metrizable](../properties/metrizable.md) is [sequentially compact](../properties/sequentially-compact.md).

## Proof

A nonmetrizable dyadic space contains a copy of the [Cantor cube $2^{\omega_1}$](../spaces/cantor-cube-omega-one/index.md), by the construction in the proof of the theorem on [small bases and dyadic spaces](small-weight-or-dyadic-metrizability.md). The copy is compact, hence closed. A closed subspace of a sequentially compact space is sequentially compact, but $2^{\omega_1}$ is [not sequentially compact when $\mathfrak s=\aleph_1$](cantor-cube-splitting-number.md). $\blacksquare$
