---
property: aspherical
value: true
when: [aspherical]
status: lean
lean: TopologyByExample.AttachedRay.aspherical
lean_proof: "by have := h_aspherical; exact TopologyByExample.AttachedRay.aspherical (TopologyByExample.AttachedRay.vertex A)"
---
Let $B$ be aspherical. Cover the ray by the open strips of heights less
than $1$ and of heights in $(n,n+2)$ for $n=0,1,\ldots$. Each strip
deformation retracts onto its copy of $B$. Projection onto that copy
extends to the whole ray, so the strip injects on fundamental groups.

The ray is a path connected [CW-complex](cw-complex.md), so it has a universal cover. Each component over a strip is a
universal cover of that strip by injectivity. It is contractible by
asphericity and the CW homotopy type. Consecutive strips meet in an open
interval, so the lifted overlaps are disjoint unions of intervals.
Mayer–Vietoris now gives zero homology in degrees at least two over any
finite initial sequence of strips, by adjoining one strip at a time.
Every singular cycle projects to bounded height, so the same vanishing
holds on the whole cover. Its first homology also vanishes by simple
connectivity. The [Hurewicz theorem](../../../theorems/acyclic-simply-connected-implies-aspherical.md)
gives trivial higher homotopy groups
of the cover and therefore of the ray. $\blacksquare$
