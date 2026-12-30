---
name: Locally finite clopen families and finite-order homeomorphisms
kind: general
concerns: {properties: [torsion-homeomorphism-group]}
status: lean
lean: TopologyByExample.HomeoGroups.LongCycles.no_escaping_orbit
---
## Statement

Suppose a sequence of pairwise disjoint clopen sets is locally
finite and each member meets the [homeomorphism orbit](../properties/finitely-many-orbits.md) of a point $x$.
Then the space admits a
[homeomorphism of infinite order](../properties/torsion-homeomorphism-group.md).

## Proof

Group the clopen sets into finite blocks of lengths $1,2,3,\ldots$.
For one block $D_0,\ldots,D_n$, choose homeomorphisms $f_i$ with
$f_i(x)\in D_i$. The set
$$
A=\bigcap_{i=0}^n f_i^{-1}(D_i)
$$
is a clopen neighbourhood of $x$. The clopen sets $f_i(A)$ lie inside
their respective $D_i$, so they are pairwise disjoint. Cycle through
them by sending $f_i(y)$ to $f_{i+1}(y)$ for $y\in A$, taking indices
modulo $n+1$.

Make these changes on every block and fix all remaining points. The
chosen copies form a locally finite family of clopen sets. Their union
is therefore closed as well as open. The map and the map cycling in
reverse are continuous inverses, since they are continuous on the
pieces of an open partition. For each $n>0$ the $n$th iterate moves
the first chosen point in the block of length $n+1$. $\blacksquare$
