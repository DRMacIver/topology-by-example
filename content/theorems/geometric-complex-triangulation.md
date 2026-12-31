---
name: Barycentric coordinates on a finite geometric simplicial complex
kind: general
concerns: {properties: [t2]}
status: lean
lean: TopologyByExample.PL.finitelyTriangulable_of_geometric
---
## Statement

Let $K$ be a finite geometric simplicial complex in a real
[Hausdorff](../properties/t2.md) topological vector space $E$.
Write $P$ for the union of its closed simplices. If $X$ is Hausdorff
and $f\colon E\to X$ is continuous on $P$ and maps $P$ bijectively
onto $X$, then $X$ admits a
[finite triangulation](../glossary/simplicial-complex.md).

## Proof

In a geometric simplicial complex each simplex is the convex hull of
affinely independent vertices. Its nonempty faces belong to the
complex, and two simplices meet in the convex hull of their common
vertices, possibly empty. The vertex sets thus form a finite
[abstract complex](../glossary/simplicial-complex.md) $A$.

Send a weight vector $w$ in $|A|$ to $\sum_v w_v v$. This map is
continuous, since the sum is finite. Every point of a simplex has
such an expression on its vertices by the definition of convex hull,
and affine independence gives uniqueness there. If a point has two
expressions on different simplices, express it on their common face.
Extending these weights by zero to either simplex gives the same
weights as before by uniqueness. Thus $|A|\to P$ is bijective.

Composing with the restriction of $f$ gives a continuous bijection
$|A|\to X$. The domain is a finite union of compact simplices and
$X$ is Hausdorff, so this is a homeomorphism. $\blacksquare$
