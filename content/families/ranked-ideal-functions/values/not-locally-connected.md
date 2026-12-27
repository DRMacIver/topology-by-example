---
property: locally-connected
value: false
status: lean
lean: TopologyByExample.IdealPoint.System.local_reflect
lean_proof: 'by have := TopologyByExample.IdealPoint.Ranked.domain_uncountable; intro h; exact h_disconnected (TopologyByExample.IdealPoint.Ranked.family.local_reflect (Y := G))'
when: [disconnected]
---
If components were open, a component would contain a nonempty
basic cylinder in difference coordinates. Its projection on a
coordinate outside the finite restrictions would then be the
whole disconnected target, contradicting connectedness of the
component. $\blacksquare$
