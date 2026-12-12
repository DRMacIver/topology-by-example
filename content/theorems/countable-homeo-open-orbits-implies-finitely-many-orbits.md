---
name: Open orbits of a countable homeomorphism group are finite in number
kind: implication
hypotheses: [countable-homeomorphism-group, open-orbits]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.finitelyManyOrbits_of_countableHomeo_openOrbits
---
## Statement

A space with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
and [open orbits](../properties/open-orbits.md) has
[only finitely many orbits](../properties/finitely-many-orbits.md).

## Proof

Suppose there are infinitely many orbits containing at least two points.
Choose distinct such orbits $O_n$ for $n\in\mathbb N$, and enumerate the
homeomorphisms as $g_n$. On each $O_n$ choose a homeomorphism of $X$
which differs from $g_n$ somewhere on $O_n$. Indeed both the identity
and a homeomorphism moving a point of $O_n$ are available.

Use the chosen map on each $O_n$ and the identity elsewhere. Every
homeomorphism preserves each orbit, and the orbits form an open partition.
Hence this map and its inverse are continuous on each piece and therefore
on $X$. The resulting homeomorphism differs from every $g_n$, a contradiction.

The union of the singleton orbits is a clopen discrete subspace. Every
homeomorphism of it extends by the identity, so its homeomorphism group is
countable. Thus the union is
[finite](discrete-countable-homeo-implies-finite.md). $\blacksquare$
