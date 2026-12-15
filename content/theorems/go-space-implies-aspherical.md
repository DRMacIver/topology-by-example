---
name: GO-spaces are aspherical
kind: implication
hypotheses: [go-space]
conclusion: aspherical
status: lean
lean: TopologyByExample.LocalHomotopy.aspherical_of_go
---
## Statement

Every [GO-space](../properties/go-space.md) is
[aspherical](../properties/aspherical.md).

## Proof

Fix $n\ge2$. A map of the $n$-cube that is constant on its boundary
has compact image $K$. Intersections with the convex neighbourhoods
of the ambient space give convex neighbourhoods in $K$, so $K$ is
a [compact GO-space](compact-go-space-implies-linearly-orderable.md)
and therefore linearly orderable. Such a space is
[aspherical](linearly-orderable-implies-aspherical.md).
A contraction in $K$ fixing the boundary gives one in the original
space by composition with the inclusion. $\blacksquare$
