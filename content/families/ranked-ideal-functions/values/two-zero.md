---
property: strongly-2-homogeneous
value: true
status: lean
lean: TopologyByExample.IdealPoint.System.two_zero
lean_proof: 'by have := h_zero; exact TopologyByExample.IdealPoint.Ranked.family.two_zero'
when: [zero]
---
[Split off a target factor](../results/absorption.md).
Either factor separates two distinct points by a clopen set, so a
continuous map into the other may prescribe their images freely.
Apply [two-coordinate shears](../results/pairs.md). $\blacksquare$
