# The ten-point model of the sphere

Section 6 of the [finite model notes](../finite-spaces-study/fpp-models.md)
lists a ten-point order. Its order complex admits a direct parametrization.
It is unnecessary to infer the homotopy type from simple connectivity and
a computation of the integral homology.

Start with the graph of the octahedron on pairs of opposite vertices
(0,1), (3,4), (7,2). In the four-cycle 3,7,4,2 insert 8 on the edge
from 2 to 3 and 9 on the edge from 2 to 4. Insert 5 on the edge from
0 to 2 and 6 on the edge from 1 to 2. At each subdivision remove the
old edge and join the midpoint to both ends and to all common neighbours.
The result is exactly the comparability graph of the order in §6.

An edge subdivision of this form gives a homeomorphism on clique
complexes. Give the new vertex twice the smaller of the two old weights
and subtract half its weight from both endpoints. At most one endpoint
has positive weight afterwards. Conversely distribute the new weight
equally between the endpoints. Both maps are continuous. The original
clique complex has a pair of nonnegative weights on each axis, at most
one positive, and total weight one. Their signed differences fill the
unit sphere of the sum norm, which is homeomorphic by radial projection
to the Euclidean unit sphere. This works for every finite number of axes.

The fixed-point property can be checked separately by the existing
order-map certificate checker. A fixed-point-free monotone map of a finite
order sends every point to an incomparable point, so propagation can start
from those domains. This argument establishes the example independently
of the separate minimum-size census.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
