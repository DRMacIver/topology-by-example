---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.FiniteTests.Data.closed_ch
    lean_proof: 'TopologyByExample.FiniteTests.Data.closed_ch (TopologyByExample.FiniteTests.identityTest TopologyByExample.OmegaOne) TopologyByExample.FiniteTests.identity_first'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.FiniteTests.Data.not_closed_no_ch
    lean_proof: 'TopologyByExample.FiniteTests.Data.not_closed_no_ch (TopologyByExample.FiniteTests.identityTest TopologyByExample.OmegaOne) TopologyByExample.FiniteTests.identity_first'
---
The [one-entry records](../../families/finite-tests/results/invariants.md)
at height zero form a closed discrete set of size $\aleph_1$.
This is the [size of the space](../../families/finite-tests/values/cardinality-aleph-one.md),
so a closed discrete set of size $\mathfrak c$ exists exactly under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
