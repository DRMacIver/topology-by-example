---
property: countably-many-clopen-sets
value: false
status: lean
lean: TopologyByExample.IdealPoint.Ranked.many_clopen
lean_proof: 'TopologyByExample.IdealPoint.Ranked.many_clopen G h_disconnected'
when: [disconnected]
---
Fix a nonempty proper clopen subset of $G$. Pull it back by
each [difference coordinate](../results/coordinates.md). Two
distinct coordinates give distinct clopen sets, since their
values can be prescribed independently. There are uncountably
many coordinates. $\blacksquare$
