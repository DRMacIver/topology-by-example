---
value: false
status: lean
lean: TopologyByExample.PowerRows.not_piCharacter_row
lean_proof: >-
  TopologyByExample.PowerRows.not_piCharacter_row
  (Classical.choice (TopologyByExample.WideLindelof.exists_matrix required_pos_ch))
---
A countable family of nonempty open sets admits a countable refinement
by cylinders, one inside each set. Choose a column outside the union of
the finite supports. Both values at this column occur in every chosen
cylinder by [density](../../families/wide-matrix-powers/results/density.md).
Thus at each point the neighbourhood fixing its bit on this column
contains none of the original sets. $\blacksquare$
