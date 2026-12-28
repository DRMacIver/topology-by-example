---
value: independent
cases:
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
    lean_proof: 'TopologyByExample.OrdinalCardinalities.not_less_of_ch (TopologyByExample.ColumnGap.Data.cardinality (TopologyByExample.ColumnGap.exists_covers_iff.mpr required_pos_bounding_2d_number_2d_aleph_2d_one).choose)'
  - axioms: [~ch]
    value: true
    status: lean
    lean: TopologyByExample.OrdinalCardinalities.less_of_not_ch
    lean_proof: 'TopologyByExample.OrdinalCardinalities.less_of_not_ch (TopologyByExample.ColumnGap.Data.cardinality (TopologyByExample.ColumnGap.exists_covers_iff.mpr required_pos_bounding_2d_number_2d_aleph_2d_one).choose)'
---
The [cardinality is $\aleph_1$](../../families/column-gaps/values/cardinality-aleph-one.md).
Since $\aleph_1\leq\mathfrak c$, strict inequality holds exactly when
the [continuum hypothesis](../../axioms/ch.md) fails. $\blacksquare$
