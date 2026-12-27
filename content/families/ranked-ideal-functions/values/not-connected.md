---
property: connected
value: false
status: lean
lean: TopologyByExample.IdealPoint.System.reflect_connected
lean_proof: 'by intro h; exact h_disconnected (TopologyByExample.IdealPoint.Ranked.family.reflect_connected (Y := G))'
when: [disconnected]
---
Evaluation at the added point is continuous and onto the target
because the constant functions are present. Its image is disconnected. $\blacksquare$
