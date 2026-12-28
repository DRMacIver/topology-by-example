---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.OrdinalCardinalities.continuum_of_ch
    lean_proof: 'TopologyByExample.OrdinalCardinalities.continuum_of_ch (TopologyByExample.TwoSidedGap.Data.cardinality (TopologyByExample.TwoSidedGap.exists_captures_iff.mpr required_pos_tower_2d_number_2d_aleph_2d_one).choose)'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch
    lean_proof: 'TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch (TopologyByExample.TwoSidedGap.Data.cardinality (TopologyByExample.TwoSidedGap.exists_captures_iff.mpr required_pos_tower_2d_number_2d_aleph_2d_one).choose)'
---
The [cardinality is $\aleph_1$](../../families/two-sided-gaps/values/cardinality-aleph-one.md),
which equals the continuum exactly under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
