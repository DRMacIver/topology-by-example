# Minimality of closed surface homeomorphism groups

TBE-OP-2006 and TBE-OP-4429 have targets RecentProgress3Part1.{TwoSphereIsMCompact,KleinBottleIsMCompact}.
The first space is OnePoint (Fin 2 → ℝ), the second an arbitrary quotient of
the closed unit square with horizontal gluing by reflection and vertical
gluing by translation, all four corners equivalent. IsMCompact quantifies
over topological group structures on copies of the bijective continuous maps
with the compact-open topology and their usual evaluation product. IsMinimalGroup
requires Hausdorff and equality with every coarser Hausdorff group topology,
using the correct order on Lean topologies.

The checked sources are J. de la Nuez González, arXiv:2210.17280v3,
Theorem 0.3, p. 2 and §§3–5, and arXiv:2303.11227, Theorem A and §5,
particularly Corollary 5.7. Both give these conclusions as special cases.
The following proof takes inspiration from arc compression but avoids general
Schoenflies, triangulation, smoothability and general position theorems by
working with straight lines in one fixed chart.

## Local displacements

Write H(U) for all homeomorphisms of X that fix the complement of U. Let τ
be a Hausdorff group topology below compact-open on Homeo(X), where X is a
compact metrizable surface without boundary. Every τ-neighbourhood contains
all uniformly small maps. Within any fixed compact part of a plane chart, it
therefore contains all homeomorphisms supported there with sufficiently small
uniform displacement in coordinates. Compactly supported maps in the chart
extend by the identity.

For every nonempty open D in a chart, there is a τ-neighbourhood all of whose
members carry D to intersect itself. Indeed choose noncommuting a,b supported
in D (move a point to a second point, and the second to a third fixing the
first, by horizontal interval motions). Then h a h⁻¹ does not commute with b
near h=1, so h(D) meets D.

Suppose τ is strictly coarser. By compactness there is a point x at which
(h,y) ↦ h(y) fails to be continuous at (1,x). Otherwise τ implies uniform
control via finite subcovers. Choose a chart open embedding of ℝ² centred at x
and rescale so its closed square of radius 1 lies inside the failing target
neighbourhood. For every neighbourhood of 1 in τ and every sufficiently small
square D of radius ≤ 1/8 about x we can find h in the neighbourhood sending
some point of D outside the unit square, and with h(D) meeting D. A path in
h(D) starting in D thus goes up to the boundary of the chart unit square.
One of the four sides works for arbitrarily small D and τ-neighbourhoods
simultaneously (finite intersection and monotonicity). Reorient the chart so
this side is the right side. In particular we have a path from x-coordinate
<1/4 to x-coordinate >3/4 inside the closed square.

For each τ-neighbourhood V and each η>0, there is an open set U in the
chart containing such a crossing in |y|<η, with H(U) ⊆ V. Compress the
unit square vertically to a narrow band by a fixed compactly supported
plane homeomorphism K preserving the x-coordinate there. Choose h small
enough that K h H(D) h⁻¹ K⁻¹ ⊆ V, choosing D first small enough by
compact-open control. Intersect K h(D) with the chart and narrow band.

## Elementary straightening of plane crossings

In an open horizontal strip, with s<t vertical boundaries, suppose U open
contains a path crossing from x<s to x>t inside the strip. Among polygonal
chains from x=s to x=t, with all intermediate vertices strictly between the
walls and inside the strip, consider those whose image under some plane
homeomorphism supported in the open box lies in U. There is at least one by
polygonal approximation to the path and clipping the crossing to its first
right and last preceding left encounter. Choose one with fewest edges. If
needed choose the endpoints once at this step and keep them fixed. Perturb
the internal points in the open preimage so all vertices are distinct and
no three are collinear, avoiding only finitely many lines at each choice.
The chain cannot have a crossing since replacing the intervening vertices
with the intersection shortens it.

There is an ear if the chain has at least two edges. This means three
consecutive vertices a,b,c forming a triangle with no other vertex in it
and no other path edge meeting it except at its endpoints a,c. The details
of the elementary combinatorial argument are below. In this case a plane
homeomorphism supported inside the same box carries the chord [a,c] into
the prescribed neighbourhood of [a,b] ∪ [b,c], and keeps the rest of the
chain inside its prescribed neighbourhood. Replacing two edges by one and
composing with this homeomorphism contradicts minimality. Thus a single
straight segment crossing the box, possibly sloped, can be moved into U by
a homeomorphism supported in the open box. Its endpoints remain fixed.

### The ear lemma using only orientation arithmetic

Use D(a,b,c) for the signed determinant with origin a. A point w is strictly
inside a triangle when all three successive edge determinants against w have
the same sign. Segments with four distinct vertices cross exactly when both
pairs of endpoints are on opposite sides of the other's line.

Triangle parity. With all five points in general position, the XOR of the
three crossings between [p,q] and the three triangle edges equals the XOR
of the two inside tests at p and q. For an elementary derivation write
h_a=D(p,q,a), etc. Then
  D(a,b,p) h_c + D(b,c,p) h_a + D(c,a,p) h_b = 0,
and the same with p replaced by q in the three coefficients. If the h's
all have one sign then neither point is inside and there is no crossing.
If h_a alone has a different sign, then p is inside iff the first and
third coefficients have the same sign, by this identity. Similarly q.
Only ab and ca can be crossed and the two crossings test precisely the sign
changes in those coefficients. Permute the names to cover the other cases.

A diagonal means a segment between nonadjacent vertices meeting no original
edge except at its ends. Take a diagonal with minimal index difference, or
the entire chain if no such diagonal exists. In this subchain choose an
internal vertex b extreme on one side of the line of the two ends. There is
an affine height H with H(b) maximal on this subchain, since an internal
vertex lies off the line. Set a,c the two neighbours of b. Consider T=abc.
If no other original vertex lies strictly inside T, no edge can cross ac
by triangle parity applied to each edge disjoint from a,b,c. Edges sharing
a vertex pose no new intersection by general position. No other edge enters
T either. Thus b is an ear.

Otherwise take an original vertex w inside T as high as possible above
the line ac (height positive at b). Then the open segment bw cannot cross
any edge. Indeed a crossing point r would be inside T, strictly higher
above ac than w. The higher endpoint of the crossing edge is at least that
high, cannot equal a or c and must lie inside T, since the edge cannot cross
ab or bc to leave T. This contradicts maximality.

The vertex w cannot be exterior to the subchain. This only needs proof if
the closing segment was a diagonal. Close the subchain by that diagonal.
For external vertices z evaluate the parity F(z) of the triangles from b
to each edge of the closed subchain that contain z, taking triangles over
the two edges at b as empty. For consecutive external vertices z,z' this
parity is unchanged by triangle parity, since the spoke crossings cancel
twice (including cancellation at the two edges incident with b) and [z,z']
misses the polygon. At the relevant original endpoint F=0 since that endpoint
is strictly x-extreme. But F(w)=1. Indeed, for any edge uv not incident
with b, the triangle buv contains w iff u and v are on opposite sides of
the line bw. To see the nontrivial direction, the opposite signs force
D(b,u,w) and D(b,w,v) to have the same sign. Since H(b) is maximal and
H(b)>H(w) (w is in T), the identity
  D(b,u,w)(H(b)-H(v)) + D(b,w,v)(H(b)-H(u))
     = D(b,u,v)(H(b)-H(w))
forces this also to be the sign of D(b,u,v). Since bw does not cross uv,
D(u,v,w) has that same sign. This proves the test. Summing the tests around
the closed subchain excluding b leaves exactly the side difference between
a and c, which is 1 since w is inside T. Hence w belongs to the subchain.
The visible diagonal bw now contradicts minimality of the old diagonal, or
the absence of any diagonal for the original chain.

### Straightening one corner

Use affine barycentric coordinates λ_a,λ_b,λ_c with respect to abc.
Write d=b-(a+c)/2, t=λ_b, u=λ_c-λ_a, W=1-|u|. Adding rd increments t by r
and leaves u unchanged. With δ>0 and 0<α<1 the map
  x ↦ x + α max(0,min(W-t,W+t/δ)) d
is a homeomorphism. Its inverse subtracts
  α max(0,min((W-t)/(1-α),(δW+t)/(δ+α))) d.
These are the increasing piecewise linear maps along each d-line through
the fixed interval endpoints at t=-δW and t=W and with t=0 moved to αW.
The support is inside the open double triangle with third vertices b and
(a+c)/2-δd. For δ small the latter point belongs to the open box, so all
moved points are strictly inside the box even when a or c lies on a wall.
On ac the formula tends uniformly to [a,b] ∪ [b,c] as α tends to 1. On
the compact remainder of the path the displacement tends uniformly to zero
as δ tends to 0, uniformly in α. Each point of that remainder has either
W-t≤0, giving an arbitrarily small bound on the positive part in a small
neighbourhood, or t<0, giving vanishing for all sufficiently small δ near
that point. Use a finite subcover.

## Compression on a straight horizontal segment

For every τ-neighbourhood V there is an open neighbourhood N of
L=[1/4,3/4]×{0} with H(N)⊆V. Choose W sufficiently small for the conjugations
and products below, and ε so that ε-small homeomorphisms in the fixed chart
rectangle are in W. Partition L into n closed successive segments of length
< ε/2. Choose W' so small that n products from W' are in W. For each segment
[s,t] choose the crossing U above with H(U) inside a still smaller
neighbourhood. Require η<ε/4, also so small that a vertical adjustment by
≤η lies in the latter smaller neighbourhood. Apply the straightening argument
in (s,t)×(-η,η). Its sloped chord can be carried to the horizontal chord by
an η-small vertical shear, tapering away from the strip. Equivalently first
use the inverse shear on the horizontal chord and then straighten, conjugating
the straightener by the shear. We obtain a homeomorphism F_i supported in
(s,t)×(-2η,2η) sending the horizontal segment inside a set U_i with H(U_i)⊆W'.
Only the shear has to be τ-small relative to W'. The straighteners together
have disjoint supports of diameter < ε, so their product F belongs to W.
It agrees with F_i on each segment. Hence there are open neighbourhoods N_i
of the successive segments with F H(N_i) F⁻¹ ⊆ W'.

Take a tiny initial open disk D at the first endpoint with H(D)⊆W. Extend
the portion of the horizontal line it contains by a homeomorphism supported
in N_1, using an increasing interval motion to stretch an arbitrarily
short initial subsegment past the other endpoint. Repeat in N_2 and so on,
keeping the earlier points in the image. For the resulting product g,
F g F⁻¹ lies in W, so g lies in W³. Since g(D) contains L and
H(g(D))=g H(D) g⁻¹, the desired inclusion follows by taking W⁷⊆V.
By conjugating with a fixed vertical translation near L the same holds for
any horizontal translate in the chart, in particular all L at heights
between -1 and 1.

## Displacing a rectangle

Choose a small fixed open rectangle D inside the left half of the preceding
strip. To contradict the first observation it suffices to send D wholly
to the right of itself by a homeomorphism in any given τ-neighbourhood.
Choose W with W⁶ inside that neighbourhood and a uniform ε bound in our
chart for W. Cover the y-range of D by finitely many closed intervals in
two alternating colours, each interval with a slightly larger open interval
of width < ε, and these larger intervals disjoint for each colour. For
each core choose a horizontal motion supported over the larger interval,
nondecreasing in the sense x' ≥ x and preserving y, moving all x in D's
horizontal range strictly to its right for y in the core. Use a narrower
support band whose closure is inside the larger one. For a fixed colour
and n motions take W' with (W')ⁿ ⊆ W and apply the horizontal segment result
along the middle of each band. By vertical compression inside each larger
interval, the support of the corresponding motion can be moved inside the
resulting arbitrarily thin ribbon. These compressions are ε-small together
and hence cost just one W in each direction, so the product of the motions
of this colour belongs to W³. The two colours together displace D.

## Spaces and transport

Use the existing one-point / sphere homeomorphisms or stereographic charts
for the first target. For the second, use CWKleinBottle, the existing orbit
quotient of the plane by translations and reflected translations. Swap the
two axes of the square and scale by 2 before applying the orbit projection.
Its covering-map theorem gives the required charts. Compare the compact
square quotient with the supplied q via fibre equality and the universal
property of quotient maps. Transfer the minimality statement to the
specified group copies using evaluation and the compact-open topology.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
