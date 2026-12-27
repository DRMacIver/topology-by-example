---
property: torsion-free-fundamental-group
value: false
when: [torsion]
status: lean
lean: TopologyByExample.BlowUp.Examples.Handled.torsionFree
lean_proof: "fun h ↦ h_torsion ((TopologyByExample.BlowUp.Examples.Handled.torsionFree k r).mp h)"
---
The [fundamental group](../results/fundamental-group.md)
is that of $|P|$, just as for the
[ordinary blow-up](../../order-complex-blow-ups/results/fundamental-group.md).
For these orders this group [has nontrivial torsion](../../order-complex-blow-ups/values/torsion.md).
$\blacksquare$
