---
property: ultraparacompact
value: true
status: lean
lean: TopologyByExample.IdealPoint.Ranked.function_ultra
lean_proof: 'by have := h_zero; exact TopologyByExample.IdealPoint.Ranked.function_ultra G'
when: [zero]
---
Refine the given open cover by basic clopen sets. Choose countably
many covering the space, then subtract from each the union of its
predecessors in the enumeration. These disjoint clopen differences
still cover. $\blacksquare$
