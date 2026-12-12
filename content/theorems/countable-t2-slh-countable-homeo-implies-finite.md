---
name: Countable Hausdorff strongly locally homogeneous spaces with countably many homeomorphisms are finite
kind: implication
hypotheses: [countable, t2, strongly-locally-homogeneous, countable-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_countable_slh_countableHomeo
lean_proof: TopologyByExample.HomeoGroups.finite_of_countable_slh_countableHomeo X
---
## Statement

Every [countable](../properties/countable.md) [Hausdorff](../properties/t2.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is finite.

## Proof

Suppose the space is infinite. It cannot be
[discrete](discrete-countable-homeo-implies-finite.md). By strong local
homogeneity some nonempty open set $W_0$ consists entirely of nonisolated
points. Enumerate the points of the space as $x_n$ and its homeomorphisms
as $g_n$.

Inside $W_n$ choose two distinct points different from $x_n$ and give
them disjoint open neighbourhoods $U_n$ and $W_{n+1}$ inside $W_n$.
By Hausdorff separation we can also arrange that $W_{n+1}$ misses some
neighbourhood of $x_n$. The sets $U_n$ are disjoint and locally finite,
since that neighbourhood misses every later $U_m$.

Choose a point of each $U_n$. If $g_n$ moves it, take the identity.
Otherwise strong local homogeneity gives a homeomorphism moving it and
fixing everything outside $U_n$. Use the chosen maps on the respective
$U_n$ and fix the remaining points. By local finiteness this map and its
inverse agree locally with finite compositions of homeomorphisms.
The resulting homeomorphism differs from every $g_n$, a contradiction.
$\blacksquare$
