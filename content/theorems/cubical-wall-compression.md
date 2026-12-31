---
name: Sliding a segment of a cubical wall towards one endpoint
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Slide.compress
---
## Statement

Let $S\subseteq\mathbb R^3$ be a
[cubical wall of Euler characteristic two](cubical-wall-cuts.md).
Suppose the segment $[x,y]$ lies in $S$, with $x\ne y$.
Let $O$ be open with $[x,y]\setminus\{x\}\subseteq O$ and let
$V$ be a neighbourhood of $x$.

There is a homeomorphism $g$ of $\mathbb R^3$, supported in a
compact subset of $O$ and given by
[finitely many affine formulas](finite-affine-shear.md), such
that $g(S)=S$ and $g([x,y])\subseteq V$.

## Proof

*Translating in a chart.* The [chart for a monotone union of
octants](cubical-wall-chart.md) flattens a local piece of the
wall to a plane by a homeomorphism with finitely many affine
formulas. On the wall it agrees with a linear projection after
centring the coordinates.

Consequently a translation along a compact family of straight
tracks on this local wall can be realised by an ambient
homeomorphism preserving $S$. Project the translation into the
plane and use a [confined shear](finite-affine-shear.md) with
constant speed one, supported in the image of the open portion
of the chart allowed for the motion. Conjugate back. On any
other parallel track of the same length in the local wall,
its initial point moves by some fraction of that translation.
The tapered translation preserves the plane, and the support
condition ensures that the resulting map preserves the whole wall.

*Shortening the segment.* Write $p(t)=x+t(y-x)$. Near any
$t\in(0,1]$, choose a chart as above in $O$. For sufficiently
close parameters $b<a$ in this neighbourhood choose $\delta>a-b$
so small that $b-2\delta>0$ and $p([b-2\delta,a])$ lies in the
chart. Translate $p([b,a])$ backwards by $a-b$ in the parameter,
using only the part of the chart off $p([0,b-\delta])$.
All prescribed tracks lie there. Points with parameter between
$b-\delta$ and $b$ move backwards by at most $a-b$ and all
earlier points stay fixed. Thus the whole initial segment up
to $a$ goes into the initial segment up to $b$.

Choose $s>0$ small enough that $p([0,s])\subseteq V$.
Subdivide $[s,1]$ finely enough for each consecutive pair
to admit this shortening, by compactness and the Lebesgue number
lemma. Apply the shortenings starting from the largest parameters.
Their composite has the required properties. $\blacksquare$
