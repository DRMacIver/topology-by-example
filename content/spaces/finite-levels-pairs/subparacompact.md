---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.FiniteLevels.Point.pairs_subpara
    lean_proof: 'TopologyByExample.FiniteLevels.Point.pairs_subpara.mpr'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.FiniteLevels.Point.pairs_subpara
    lean_proof: 'fun h ↦ mt TopologyByExample.FiniteLevels.Point.pairs_subpara.mp h'
---
By the [subparacompactness criterion](../../families/bounded-finite-subsets/results/order-one.md)
we need precisely $\mathfrak c\le\aleph_1$, which is equivalent
to the [continuum hypothesis](../../axioms/ch.md). $\blacksquare$
