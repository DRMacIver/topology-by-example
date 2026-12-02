---
name: Uniform-height cones are path connected
kind: transfer
operator: uniform-cone
clauses:
- - result.path-connected
lean: instance
status: lean
---
## Statement

Every uniform-height cone is path connected.

## Proof

Every positive-height point is joined to the apex by its radial segment. Concatenating two such paths joins any two points. If the original space is empty, the cone consists of its apex. $\blacksquare$
