---
name: Collapsing a Z-embedded Hilbert cube
kind: general
concerns:
  spaces: [hilbert-cube]
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.ConeSquare.IsCube.collapse
---
## Statement

Let $A$ be a [Z-set](hilbert-cube-z-set-approximation.md) in the
[Hilbert cube](../spaces/hilbert-cube/index.md) $Q$ with $A\cong Q$.
If $p\colon Q\to Y$ is a continuous surjection onto a compact metrizable
space that identifies precisely the points of $A$ with one another, then
$Y$ is homeomorphic to $Q$.

## Proof

Write $I=[0,1]$. Since $I\times Q\cong Q$ and $\{0\}\times Q$ is a Z-set,
[Z-set unknotting](hilbert-cube-z-set-unknotting.md) gives a parametrisation
of the domain by $I\times Q$ carrying this face onto $A$.

Use compatible metrics on $Y$ and $Q$ and the maximum metric on $I\times Q$.
Fix $\varepsilon>0$. By compactness and constancy on the bottom face, some
$a>0$ gives $p([0,a]\times Q)$ diameter less than $\varepsilon$. Indeed,
the inverse image of the ball of radius $\varepsilon/2$ about the image
of $A$ contains such a strip.

Embed $Q$ into itself by setting a long initial string of coordinates
equal to zero and using the rest for the input coordinates. Make the
string long enough that the image has diameter less than $\varepsilon$.
This is possible because the metric induces the product topology on a
compact space. Use that embedding on the bottom of the strip and the
identity on its top. The union of the end faces is a Z-set in the strip,
as the interval can be pushed into its interior. The same holds for its
closed subsets. Unknotting extends the two maps to a homeomorphism of
the strip. Extend by the identity to obtain a homeomorphism $h$ of the
whole cylinder.

Then $p\circ h$ is uniformly within $\varepsilon$ of $p$ and the only
nontrivial fibre of $p$ has image of diameter less than $\varepsilon$
under $h$. [Bing's shrinking criterion](shrinking-compact-quotients.md)
finishes the proof. $\blacksquare$
