---
property: torsion-free-fundamental-group
value: true
when: [acyclic, t0, aspherical]
status: lean
lean: TopologyByExample.BeadChain.torsionFree
lean_proof: "by have := h_acyclic.pathConnected; have := h_t0; have := h_aspherical; exact TopologyByExample.BeadChain.torsionFree p"
---
Suppose a positive power of a loop is nullhomotopic. The loop and
the nullhomotopy together have compact image, contained in a finite
interval of blocks. This interval is [$T_0$](t0.md) and
[aspherical](aspherical.md). Its finite order complex has the same
homotopy groups, so its fundamental group is
[torsion-free](../../../theorems/compact-cw-complex-aspherical-implies-torsion-free-fundamental-group.md).
Thus the original loop is nullhomotopic in the interval and hence
in the chain. $\blacksquare$
