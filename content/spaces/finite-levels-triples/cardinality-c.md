---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.OrdinalCardinalities.continuum_of_ch
    lean_proof: 'TopologyByExample.OrdinalCardinalities.continuum_of_ch (TopologyByExample.FiniteLevels.Point.ordinal_size (k := 1) (n := 3) (by decide))'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch
    lean_proof: 'TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch (TopologyByExample.FiniteLevels.Point.ordinal_size (k := 1) (n := 3) (by decide))'
---
The [space has size](../../families/bounded-finite-subsets/results/sizes.md)
$\aleph_1$, so equality with $\mathfrak c$ is exactly the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
