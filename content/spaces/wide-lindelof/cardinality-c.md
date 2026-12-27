---
value: true
status: lean
lean: TopologyByExample.PowerRows.size
lean_proof: >-
  TopologyByExample.PowerRows.size
  (Classical.choice (TopologyByExample.WideLindelof.exists_matrix required_pos_ch)) required_pos_ch
---
There are at most $\aleph_1$ rows. If there were only countably
many, the space would be separable. Its [regularity](regular.md)
would [bound its weight by the continuum](../../theorems/separable-regular-implies-weight-at-most-c.md),
contradicting the [weight bound](weight-at-most-c.md). Apply CH. $\blacksquare$
