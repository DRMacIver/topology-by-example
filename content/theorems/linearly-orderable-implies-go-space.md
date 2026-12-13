---
name: Every linearly orderable space is a GO-space
kind: implication
hypotheses: [linearly-orderable]
conclusion: go-space
status: lean
lean: TopologyByExample.generalizedOrdered_of_orderable
---
## Statement

Every linearly orderable space is a GO-space.

## Proof

The open rays are convex, and finite intersections preserve convexity.
These intersections form a base. The topology is T₁ since the complement
of a singleton is the union of two open rays. $\blacksquare$
