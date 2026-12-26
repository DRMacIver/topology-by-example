---
name: Local bases of ray spaces
kind: transfer
operator: ray-resolution
clauses:
  - [result.first-countable]
  - [result.locally-arc-connected]
  - [result.locally-contractible]
status: lean
lean: TopologyByExample.RaySpace.localContractible
lean_proof: >-
  ⟨TopologyByExample.RaySpace.firstCountable,
  TopologyByExample.RaySpace.locallyArcConnected,
  TopologyByExample.RaySpace.localContractible⟩
---
## Statement

Every [ray space](../operators/ray-resolution.md) is
[first countable](../properties/first-countable.md),
[locally arc connected](../properties/locally-arc-connected.md)
and [locally contractible](../properties/locally-contractible.md).

## Proof

*Countability.* In $B(p,V,d)$ take rational endpoints for $V$ and
a positive rational $d$. These sets form a countable local base at
each point of the ray labelled $p$.

*Arcs.* Fix $x=(p,a)$ in the central interval. On any one ray,
ordinary closed intervals join pairs of points in the basic set.
For points on two comparable rays, take the point on the lower ray
as the endpoint of the segment from height zero to the specified
height on the higher ray. This is an embedded interval. Near the
endpoint the subspace neighbourhoods contain initial segments and
can be chosen to meet the higher ray in arbitrarily short ones.

For incomparable rays use two such segments with common endpoint
$x$. In their union a noncentral point has neighbourhoods missing
the other segment, by incomparability. At $x$ the basic sets cut
out arbitrarily short initial segments on both rays. Signed height,
with value zero at $x$ and opposite signs on the two segments, is
therefore a homeomorphism onto a closed interval.

*Contraction.* At time $u\in[0,1]$ replace a central height $t$ by
$(1-u)t+ua$. On each higher ray replace $t$ by $(1-u)t$ for $u<1$
and send the entire ray to $x$ at $u=1$. These maps stay in the
given basic set.

Along any fixed ray the formula is jointly continuous in time and
height, including the last instant by the endpoint description.
For a basic neighbourhood of the image, this gives an interval of
times and an interval of heights working on the given ray. At a
time below one restrict the time interval to exclude one. Nearby
points on strictly higher rays need only have heights below the
bound of the target neighbourhood, since their heights decrease
and their labels stay above the image label. At the final time
their image is $x$ itself. This proves continuity on the whole
product and gives the required contraction. $\blacksquare$
