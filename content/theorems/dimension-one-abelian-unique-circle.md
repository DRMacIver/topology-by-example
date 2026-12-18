---
name: "An abelian fundamental group permits at most one circle"
kind: general
concerns: {properties: [t2, normal, dim-at-most-one, abelian-fundamental-group, path-connected], spaces: [circle]}
status: lean
lean: TopologyByExample.PolishSpaces.circles_equal
---
## Statement

In a path connected normal Hausdorff space of dimension at most one
with abelian fundamental group, any two embedded circles have the
same image.

## Proof

The two images are [comparable by inclusion](dimension-one-abelian-circles-comparable.md).
If one were properly contained in the other, it would embed in a
punctured circle and hence in the real line. A compact connected
nondegenerate subset of the line is an interval and has a cut point,
whereas the circle has none. $\blacksquare$
