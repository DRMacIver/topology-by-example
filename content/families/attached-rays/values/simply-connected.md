---
property: simply-connected
value: true
when: [simple]
status: lean
lean: TopologyByExample.AttachedRay.simply
lean_proof: "by have := h_simple; exact TopologyByExample.AttachedRay.simply (TopologyByExample.AttachedRay.vertex A)"
---
Write $U_n$ for the part of height less than $n+1$.
The first part $U_0$ deformation retracts onto the copy at zero.
To get $U_{n+1}$, adjoin the open part of heights in $(n,n+2)$,
which retracts by sliding along the ray onto the copy at $n+1$.
The intersection is an open interval. The van Kampen theorem gives
simple connectivity by induction. Every loop has compact image and
thus lies in some $U_n$, where it contracts. $\blacksquare$
