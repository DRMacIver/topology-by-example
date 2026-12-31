---
name: Finite triangulations of closed topological three-manifolds
kind: general
concerns: {properties: [compact, t2, locally-n-euclidean, topological-manifold]}
status: lean
lean: TopologyByExample.PL.finitelyTriangulable_of_three
references:
  - {source: differential-geometry-2026, locator: "PiecewiseLinear, Approximation/Manifold, ChartGluing and TriangulationExistence"}
---
## Statement

Every [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space $X$
[locally homeomorphic to $\mathbb R^3$](../properties/locally-n-euclidean.md)
admits a [finite triangulation](../glossary/simplicial-complex.md).

## Proof

If $X$ is empty, use the empty complex. Otherwise choose a finite
cover by coordinate neighbourhoods. Their countable bases together
form a countable base for $X$.

*Choose compatible piecewise linear coordinates.* In a piecewise linear
atlas, near each point of an overlap the coordinate change is
affine on each member of a finite cover by polytopes. Each coordinate
neighbourhood has such an atlas by itself. To pass to unions use the
three-dimensional piecewise linear approximation theorem and the
chart gluing theorem. The former permits approximation of a
homeomorphism between open parts of second-countable piecewise
linear three-manifolds by a piecewise linear homeomorphism between
the same open parts. In a compatible metric on the range the error
may be bounded by any prescribed continuous positive function on the
domain. The latter theorem, given this approximation property, supplies
a piecewise linear atlas on the union of two open sets carrying such
atlases in a locally compact second-countable Hausdorff space.
These hypotheses hold here. Applying the gluing theorem successively
gives a piecewise linear atlas on $X$.

*Triangulate.* In the new coordinates take closed cubes lying in
the chart images whose interiors pull back to a cover of $X$. Keep
finitely many by compactness. Suppose a part of $X$ has a finite
polyhedral parametrisation compatible with the atlas. The polytope
gluing theorem gives such a parametrisation for its union with the
inverse image of one more cube. Beginning with the empty complex
and applying the theorem successively gives a finite geometric
simplicial complex in a Euclidean space and a continuous bijection
from its underlying space onto $X$. Extend the parametrising function
arbitrarily outside the complex, using nonemptiness of $X$.
[Barycentric coordinates](geometric-complex-triangulation.md) give
the required triangulation. $\blacksquare$
