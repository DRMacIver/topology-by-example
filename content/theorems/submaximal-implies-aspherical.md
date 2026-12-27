---
name: 'Submaximal spaces are aspherical'
kind: implication
hypotheses: [submaximal]
conclusion: aspherical
status: lean
lean: TopologyByExample.SubmaximalSpace.aspherical
---
## Statement

Every [submaximal](../properties/submaximal.md) space is
[aspherical](../properties/aspherical.md).

## Proof

Represent an element of $\pi_n(X,x)$, $n\ge 2$, by a map from the
$n$-cube to $X$ constant at $x$ on the boundary.
[Deform the map](submaximal-finite-image.md) relative to the
boundary to make its image finite.
This subspace is [$T_{1/2}$](submaximal-implies-t-half.md),
since an open or closed singleton remains so in any subspace.
It is [aspherical](finite-t-half-imply-aspherical.md), so the new
map is nullhomotopic relative to the boundary already within its
image. Composing with inclusion and adjoining the first deformation
gives the required nullhomotopy in $X$. $\blacksquare$
