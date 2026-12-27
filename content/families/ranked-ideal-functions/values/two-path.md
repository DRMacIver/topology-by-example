---
property: strongly-2-homogeneous
value: true
status: lean
lean: TopologyByExample.IdealPoint.System.two_path
lean_proof: 'by have := h_path; exact TopologyByExample.IdealPoint.Ranked.family.two_path'
when: [path]
---
[Split off a target factor](../results/absorption.md).
Both factors are path connected and completely regular, so maps
in either direction can prescribe two values at distinct points.
The [two-coordinate shears](../results/pairs.md) then realize any
matching of ordered pairs. $\blacksquare$
