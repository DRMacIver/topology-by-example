# Simple stars of successive orders

Young's problem 3324, its consequence 2035 and Lewis's hierarchy 2048
are proved in [OdHierarchy](../../lean/TopologyByExample/OpenProblems/Resolved/OdHierarchy.lean).
The equivalence with 4227 was proved earlier. The input is Hoehn and
Maldonado-Garcia, [Combinatorial n-od covers of graphs](https://arxiv.org/abs/2506.11979v1),
especially §§4, 6 and 7. Their Theorem 7.1 starts at n = 3. The proof below
works for n ≥ 2. It concerns the approximation and proper subcontinua
assertions in the catalogue. There is no assertion here about planarity.

## The map

Write T for the union of the n+1 coordinate arms of a cube, measuring
radii from 0 to 2. Put d = 2n+2. On arm i mark radii j/d for j from 0
to 2n+1, and the endpoint 2. The common origin goes to the tip of arm
0, odd marks to the origin, and the mark with j = 2q, 1 ≤ q ≤ n, to
radius 2−i/n on arm q. Map the intervening segments linearly. The last
piece goes out on arm 0, first to radius 1 at input radius 1, then
preserving radius. These maps agree at the origin. Arm 0 alone maps
onto T. Take the stationary inverse limit of this surjective map B.
Its projections separate points and their fibres are nested. On the
compact set of pairs at distance at least ε, some one projection
already separates all the pairs.

## Why proper subcontinua are arcs

Let A be a nondegenerate proper subcontinuum and Aⱼ its projection to
stage j. All sufficiently late Aⱼ are proper, since the projections
determine a compact subset of the limit. Call the part of each arm at
radius ≥ 1 its tail. Tails map into tails. If Aⱼ meets the origin and
a tail it contains an entire unit initial segment. Its first image
contains arm 0 and its second is T. This cannot happen late. Once a
late Aⱼ contains the origin, no later Aₖ can meet a tail. A later
occurrence of the origin would map to a tail. Thus eventually all
projections avoid the origin and lie in single arms.

Eventually B is injective on these projected intervals. Indeed the
odd turns are excluded because they map to the origin. If all late
intervals meet tails, a positive internal peak cannot belong to one
of them, since a separating odd turn would also belong. If any late
interval misses all tails, every later interval misses all tails and
cannot contain a peak mapping to one. Thus the monotone pieces suffice
even when a peak is truncated and its excursion misses the tip of
the target arm. A late projection now embeds A into an interval.
Compactness and connectedness make its image an arc. Two proper
subcontinua cannot cover the limit since their late projections miss
the origin.

## Why the smaller star fails

Use δ = min(1/3, 1/n). Subdivide each edge from radius 0 to 1+t on
arm i at the marked radii. Under B its sequence of outer arm labels
is 0,1,…,n,0, interspersed with origins. All intermediate outer
radii are 2−i/n. The two end radii are 2 and 1+t. The last piece can
be read at prescribed output radius z by taking input radius
max(z,(z+2n+1)/d). Hence a drawing of each iterated diagram on T
reads precisely the coordinates of the corresponding iterate of B.

A cover indexed by the infinite subdivided n-od, with intersecting sets
having equal or adjacent indices and with each coordinate varying by
less than δ on each set, supplies a marked combinatorial cover. Such
a cover remembers the arm labels. At a straight passage through a
noncentral outer mark, any coincident mark on that arm must have
radius less than the traversed radius plus δ.

[The contraction argument](parcels/ods.md) chooses a common internal
colour crossed straight and away from the hub by all the words. The
radial inequality and the spacing 1/n distinguish the original input
arms there. For any fixed input arm, mark the outward edges at the
chosen colour encoding that arm. The parity of marked edges between
the hub and a vertex changes across exactly the marked edges. Along
each expanded word this bit changes exactly when the original arm
was the chosen one. Connectivity recovers all old labels up to a
constant for each bit. Compressing the walks now gives a cover of the
old diagram with the same radial bound. At the initial diagram the
n+1 distinct arm labels require n+1 neighbours of one vertex, which
is impossible. This works at every subdivision depth.

For an open star cover U of the limit take at stage k the sets
Vᵢ consisting of points whose whole fibre lies in Uᵢ. The complements
are compact images of closed sets. Compactness and shrinking fibres
give a cover at every sufficiently late stage, and surjectivity keeps
the intersection restriction. Hence some Uᵢ contains two points at
radial distance at least δ in the first projection. Apply this to
pullbacks of arbitrarily fine star covers along any map to the n-od.
Compactness of the separated pairs gives actual equality of the two
images. Uniform continuity of the first projection gives a common
positive lower bound in the metric of the limit.

The [space files](../../lean/TopologyByExample/Spaces/OdSpace) contain the
bond, its limit, proper subcontinua and drawings. The [diagram files](../../lean/TopologyByExample/Theorems/OdExpansion)
prove the combinatorial obstruction.
[GraphApproxDescent](../../lean/TopologyByExample/Theorems/GraphApproxDescent.lean)
handles the open covers for general nested projections.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
