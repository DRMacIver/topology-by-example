# The totally path-disconnected case under CH

**Status.** Informal argument for combinations 1019 and 1464 of Volume 1.
The [twisted disk](twisted-disk.md) with circle fibres has been formalised.
The following variant has not. It would supply the two remaining Suslin
profiles under CH alone. It does not provide an unconditional witness.

## A one-point resolution

Use the sphere $S$ as base throughout, avoiding a boundary. There is a continuous
surjection $c:S\to S$ with a single nontrivial fibre $K$, a pseudo-arc.
One can use the [planar pseudo-arc construction](../lean/TopologyByExample/Spaces/PseudoArc.lean)
in the library. Its successive closed chain supports are closed disks, being
images of closed rectangles by plane homeomorphisms. Each lies in the
interior of its predecessor, and their intersection is $K$.

Here is the shrinking argument. Name those disks $D_n$. Starting with
the identity $h_0$, postcompose $h_n$ by a homeomorphism supported in
$h_n(D_n)$, fixing its boundary, to give $h_{n+1}$ with
$\operatorname{diam}h_{n+1}(D_{n+1})<2^{-n}$. In a chart identifying
$h_n(D_n)$ with the round disk, the compact inner disk lies in some
concentric disk of radius less than one. An increasing piecewise linear
change of radius suffices. Later changes stay inside the resulting small
disk, so the homeomorphisms converge uniformly. Their limit $c$ is onto
by compactness. It collapses $K$ and separates every other pair, since a
point outside $D_n$ is fixed in the image after stage $n$, outside the
image of the whole remaining disk. Write $o=c(K)$. The restriction off
$K$ is a homeomorphism onto $S\setminus\{o\}$ by closedness relative to
that subspace. The pseudo-arc has empty interior and contains no
nonconstant path, since a nonconstant path in a Hausdorff space contains
an arc and no subcontinuum of the pseudo-arc is decomposable.

Given $p\in S$ and countably many sets $A$ accumulating at $p$ off $p$,
there is a homeomorphism $h:S\to S$ taking $p$ to $o$ such that the
single-valued inverse of $h^{-1}c$ off $p$ has every point of $K$ as a
cluster value on each $A$. Indeed, repeat all pairs of a set and a basic
open set meeting $K$ infinitely often. At step $n$, choose $a_n\in A$
near $p$, distinct from it, and $b_n$ in the specified open set off $K$
with $c(b_n)$ near $o$. In fixed plane charts around $p,o$ centred at zero,
require both sequences of positive radii of $a_n,c(b_n)$ to be strictly
decreasing to zero. Map the first sequence of radii onto the second by
an increasing piecewise linear homeomorphism and interpolate the required
rotations between consecutive radii. Use charts on once-punctured spheres,
extend the radial homeomorphism to infinity, and match the missing points.
This gives $h(a_n)=c(b_n)$ as required.

## Simultaneous resolution

Under CH enumerate the nonconstant paths in $S$ and the closed subsets
of $S$ in parallel in length $\omega_1$. Assign the path $g_\alpha$ a
fresh point $p_\alpha$ in its image, possible since that image has size
continuum. At this point include every earlier closed set accumulating
there among the tests. Also include the images of shrinking neighbourhoods
of a boundary point of $g_\alpha^{-1}\{p_\alpha\}$ in the parameter
interval. These accumulate off the centre because the time fibre is
nonempty, closed and proper. Use the preceding construction to obtain
$c_\alpha=h_\alpha^{-1}c$ and form the compact Hausdorff space
$$
X=\{(s,(x_\alpha))\in S\times S^{\omega_1}:
       c_\alpha(x_\alpha)=s\text{ for every }\alpha\}.
$$
The projection to the base is onto and has connected fibres, each a point
or a copy of $K$. Hence $X$ is connected. Each projection onto a single
factor $x_\alpha$ is also onto with connected fibres. A fibre of that
projection is either a singleton or the whole fibre of the base projection
over some other centre.

At a point over a centre the corresponding factor projection separates
it from every other point. Off the centres the base projection does so.
For any neighbourhood take an open subneighbourhood and project its closed
complement by this separating projection. The image is closed and misses
the projected point. A connected open neighbourhood avoiding the image
pulls back to a connected open neighbourhood inside the original one.
Here we used that a closed surjection with connected fibres pulls back
connected sets to connected sets. Thus $X$ is locally connected.

For closed $H$ in $X$, its base projection $F$ appears in the enumeration.
At all later centres in $F$, except the countably many isolated points of
$F$, the test for $F$ forces the whole fibre into $H$. Indeed the image of
$H$ in the corresponding factor is closed, contains all inverse values
on $F$ off the centre, and hence contains $K$. The factor projection is
one-to-one above $K$. Thus $H$ is determined by the base and countably
many exceptional coordinates, making it a closed $G_\delta$ as before.

Any path with nonconstant base projection would have to lift its enumerated
projection in the designated factor. Its shrinking time windows force every
point of $K$ as a cluster value there, contradicting continuity. A path
with constant projection is constant because $K$ is totally path disconnected.

This gives 1019 and the sum of two copies gives 1464. The usual product,
cone, sum and blow-up operations give the other seven Suslin profiles.
Together with Filippov's example this would give all eleven under CH,
even in Jensen's model without Suslin trees.

## Why shrinking more carefully cannot remove CH here

This particular construction falls under [Kunen's open colouring
obstruction](https://arxiv.org/abs/0808.2795), §4. Over each centre,
take three disjoint open patches in its factor meeting $K$. Their inverse
images in $X$ project to sets intersecting pairwise only at that centre,
since the inverse in that factor is single-valued elsewhere. Under SOCA
this implies an uncountable discrete subspace, contrary to hereditary
Lindelöfness. A ZFC construction must avoid this pattern, irrespective
of the choice of twisting homeomorphisms.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
