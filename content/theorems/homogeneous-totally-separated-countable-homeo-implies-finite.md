---
name: Homogeneous totally separated spaces with countably many homeomorphisms are finite
kind: implication
hypotheses: [totally-separated, homogeneous, countable-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_totallySeparated_countableHomeo
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[totally separated](../properties/totally-separated.md) space with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is finite.

## Proof

Suppose the space is infinite. It has no isolated point, since otherwise
homogeneity makes it [discrete](discrete-countable-homeo-implies-finite.md).
It is [countable](homogeneous-countable-homeo-implies-countable.md), so
enumerate its points as $x_n$ and its homeomorphisms as $g_n$.

Starting with $W_0=X$, choose a proper nonempty clopen subset $W_{n+1}$
of $W_n$ missing $x_n$. Indeed, choose two distinct points in $W_n$, the
first different from $x_n$, and separate the first from both the second
and $x_n$ by intersecting two clopen neighbourhoods. Thus the differences
$U_n=W_n\setminus W_{n+1}$ form a clopen partition of $X$.

On $U_n$ choose a homeomorphism of $U_n$ disagreeing somewhere with $g_n$.
The identity suffices unless $g_n$ fixes $U_n$ pointwise. In that case
take distinct points of $U_n$ and a homeomorphism of $X$ carrying the first
to the second. Shrink a clopen neighbourhood of the first by intersecting
it with the inverse image of a disjoint clopen neighbourhood of the second,
both inside $U_n$. Interchange the resulting set with its image by that
homeomorphism and its inverse, fixing the remainder. The maps on the
partition together give a homeomorphism missing from the enumeration.
$\blacksquare$
