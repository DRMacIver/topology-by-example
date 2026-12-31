# Degree and triangulation bounds

[Further arguments](../README.md) · Informal working notes

# Large degree when orientation errors are allowed

Fix an oriented triangulated sphere with $n$ vertices. More than half the vertices have degree at most 11 since the sum of the degrees is $6n-12$. Greedily choose a pairwise nonadjacent set of such vertices of size at least $n/24$. Color all other vertices independently and uniformly by $1,2,3$.

For each selected vertex its link is an oriented cycle of length between three and eleven. Read the colors round it as a walk in the oriented triangle, allowing stationary steps. With probability at least $3^{-11}$ the walk winds once in the desired direction. For example prescribe one turn and use stationary steps for the rest. Choose the direction so a positive turn contributes degree one above the interior of the face $1,2,4$ when the center is colored 4. Give color 4 to all chosen centers with this winding, and color 1 to all other chosen centers. No face contains two of them.

By the signed count over that one target face the degree is exactly the number of successful centers. Linearity of expectation gives an assignment of degree at least $n/(24\cdot 3^{11})$, a uniform fraction of the $2n-4$ triangles. This allows negatively oriented faces. Shared neighbors do not affect the expectation. The revised question requires all nondegenerate faces to have the same sign.
## Two more exclusions

* If the hyperbolic metric can depend on the graph, extend an embedding to a triangulation of the surface and use the classical circle packing theorem for triangulations, in its variable conformal structure version. Tangent centres are joined by geodesics without crossings. Even the distance-minimizing property between the centres follows since the two open disks are disjoint. Allowing subdivision of existing edges by a bounded number of vertices at the triangulation step also suffices. The added metric quantifier matters here.
* A polynomial subdivision supporting a degree one simplicial map of a triangulated three-sphere onto the boundary of a four-simplex, nondegenerate on **every** tetrahedron, is easy. First barycentrically subdivide and color the vertices by their four face dimensions. The image is a single tetrahedron so the degree is zero. Stellarly subdivide just one small tetrahedron and give the centre a fifth color. Each of the four new tetrahedra maps nondegenerately to its own tetrahedron, and the interior of any of those images now has exactly one preimage. Thus the absolute degree is one. Subdividing instead all negatively oriented tetrahedra with the same fifth color gives a branched map positive on all tetrahedra, since each replacement reverses the contribution on each of the other four target tetrahedra relative to the old sign. The fixed-point-free symmetry question asks for more global structure.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
