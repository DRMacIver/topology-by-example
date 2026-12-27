---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.FiniteLevels.Point.real_size
    lean_proof: '(TopologyByExample.FiniteLevels.Point.real_size (k := 0) (n := 2) (by decide)).mpr'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.FiniteLevels.Point.real_size
    lean_proof: 'fun h ↦ mt (TopologyByExample.FiniteLevels.Point.real_size (k := 0) (n := 2) (by decide)).mp h'
---
The [size of the space](../../families/bounded-finite-subsets/results/sizes.md)
is $\mathfrak c$, which equals $\aleph_1$ precisely under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
