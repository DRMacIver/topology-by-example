---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.FiniteTests.Data.width_ch
    lean_proof: 'TopologyByExample.FiniteTests.Data.width_ch (TopologyByExample.FiniteTests.equalities TopologyByExample.OmegaOne) TopologyByExample.FiniteTests.equality_first'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.FiniteTests.Data.width_no_ch
    lean_proof: 'TopologyByExample.FiniteTests.Data.width_no_ch (TopologyByExample.FiniteTests.equalities TopologyByExample.OmegaOne) TopologyByExample.FiniteTests.equality_first'
---
The [cardinality](../../families/finite-tests/values/cardinality-aleph-one.md)
is $\aleph_1$. This equals $\mathfrak c$ precisely under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
