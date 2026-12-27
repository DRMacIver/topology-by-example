---
property: semimetrizable
value: false
when: [single]
status: lean
lean: TopologyByExample.MartinPower.no_semi
lean_proof: 'TopologyByExample.MartinPower.no_semi A I h_single'
---
For each upper twin $y^+$ take the open ray $U_y=(y^-,\infty)$.
If a semimetric existed, there would be an uncountable set of
upper twins for which balls of one fixed radius about $y^+$
lie inside $U_y$. Two such twins cannot be in each other’s
balls, since the earlier one misses the later ray. By symmetry
neither is in the other’s ball, so these points form an
uncountable discrete subspace.

But the factor is [compact](compact.md) and
[perfectly normal](perfectly-normal.md), hence
[hereditarily Lindelöf](../../../theorems/lindelof-perfectly-normal-implies-hereditarily-lindelof.md). $\blacksquare$
