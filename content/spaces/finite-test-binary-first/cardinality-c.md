---
value: independent
cases:
  - axioms: [continuum-power-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.FiniteTests.Data.power_eq
    lean_proof: 'TopologyByExample.FiniteTests.Data.power_eq (TopologyByExample.FiniteTests.binary TopologyByExample.OmegaOne) TopologyByExample.FiniteTests.binary_first'
  - axioms: [~continuum-power-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.FiniteTests.Data.power_ne
    lean_proof: 'TopologyByExample.FiniteTests.Data.power_ne (TopologyByExample.FiniteTests.binary TopologyByExample.OmegaOne) TopologyByExample.FiniteTests.binary_first'
---
The [cardinality](../../families/finite-tests/results/invariants.md)
is $2^{\aleph_1}$. This gives the stated
[equivalence](../../axioms/continuum-power-aleph-one.md). $\blacksquare$
