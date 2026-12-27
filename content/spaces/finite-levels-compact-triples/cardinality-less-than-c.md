---
value: independent
cases:
  - axioms: [~ch]
    value: true
    status: lean
    lean: TopologyByExample.OrdinalCardinalities.less_of_not_ch
    lean_proof: 'TopologyByExample.OrdinalCardinalities.less_of_not_ch (TopologyByExample.FiniteLevels.Point.ordinal_size (k := 0) (n := 3) (by decide))'
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
    lean_proof: 'TopologyByExample.OrdinalCardinalities.not_less_of_ch (TopologyByExample.FiniteLevels.Point.ordinal_size (k := 0) (n := 3) (by decide))'
---
Since $\aleph_1\le\mathfrak c$, the
[cardinality](../../families/bounded-finite-subsets/results/sizes.md)
$\aleph_1$ is smaller than $\mathfrak c$ exactly when the
[continuum hypothesis](../../axioms/ch.md) fails. $\blacksquare$
