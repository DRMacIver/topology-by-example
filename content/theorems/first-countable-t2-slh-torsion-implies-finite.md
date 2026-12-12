---
name: First-countable Hausdorff strongly locally homogeneous spaces with a torsion homeomorphism group are finite
kind: implication
hypotheses: [first-countable, t2, strongly-locally-homogeneous, torsion-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_firstCountable_slh_torsion
---
## Statement

Every [first-countable](../properties/first-countable.md)
[Hausdorff](../properties/t2.md) [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is finite.

## Proof

Suppose $p$ is nonisolated. By strong local homogeneity, some neighbourhood
of $p$ consists entirely of images of $p$ under homeomorphisms, so all its
points are nonisolated. Choose a decreasing countable neighbourhood base
at $p$ inside this neighbourhood. In the interior of the first base set
choose a point $q_1$ distinct from $p$. By Hausdorff separation, a
neighbourhood $U_1$ of $q_1$ inside the base set misses a later base set.
Repeat inside that later set. This gives pairwise disjoint neighbourhoods
$U_n$ of nonisolated points $q_n$, missing $p$ and eventually contained
in each neighbourhood of $p$.

On $U_n$ we can arrange that $q_n$ does not return in the first $n$
positive iterates of a homeomorphism fixing the complement. Start with
the identity. If the first return is at step $k\le n$, postcompose with
a homeomorphism moving $q_n$ and fixing everything outside a neighbourhood
inside $U_n$ that misses the preceding $k-1$ positive iterates. Strong local
homogeneity supplies this map. The earlier iterates are unchanged and
the return at step $k$ disappears.

Use these homeomorphisms on their respective neighbourhoods and fix all
other points. Away from $p$ the map agrees locally with a finite composition,
since a neighbourhood disjoint from a neighbourhood of $p$ meets only
finitely many pieces. At $p$ each sufficiently late piece stays inside
any prescribed neighbourhood, and the finite composition of the earlier
maps is continuous and fixes $p$. The same reasoning applies to the inverse.
This homeomorphism has infinite order, a contradiction. Thus the space is
discrete and hence [finite](discrete-torsion-homeo-implies-finite.md).
$\blacksquare$
