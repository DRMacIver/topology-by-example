---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.FiniteTests.Data.continuum_ch
    lean_proof: 'TopologyByExample.FiniteTests.Data.continuum_ch (TopologyByExample.FiniteTests.binary ℕ) TopologyByExample.FiniteTests.binary_nat'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.FiniteTests.Data.continuum_no_ch
    lean_proof: 'TopologyByExample.FiniteTests.Data.continuum_no_ch (TopologyByExample.FiniteTests.binary ℕ) TopologyByExample.FiniteTests.binary_nat'
---
The [cardinality](../../families/finite-tests/values/cardinality-c.md)
is $\mathfrak c$. This equals $\aleph_1$ precisely under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
