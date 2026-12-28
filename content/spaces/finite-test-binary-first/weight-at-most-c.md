---
value: independent
cases:
  - axioms: [continuum-power-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.FiniteTests.Data.weight_power_eq
    lean_proof: 'TopologyByExample.FiniteTests.Data.weight_power_eq (TopologyByExample.FiniteTests.binary TopologyByExample.OmegaOne) TopologyByExample.FiniteTests.binary_first'
  - axioms: [~continuum-power-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.FiniteTests.Data.weight_power_ne
    lean_proof: 'TopologyByExample.FiniteTests.Data.weight_power_ne (TopologyByExample.FiniteTests.binary TopologyByExample.OmegaOne) TopologyByExample.FiniteTests.binary_first'
---
The [weight](../../families/finite-tests/results/invariants.md)
is $2^{\aleph_1}$, which is at least $\mathfrak c$.
Hence the bound holds exactly when
[$2^{\aleph_1}=\mathfrak c$](../../axioms/continuum-power-aleph-one.md). $\blacksquare$
