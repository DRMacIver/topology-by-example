---
name: Zero-dimensional Hausdorff spaces with few orbits and countably many homeomorphisms are finite
kind: implication
hypotheses: [zero-dimensional, t2, finitely-many-orbits, countable-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_zeroDimensional_fewOrbits
---
## Statement

A [zero-dimensional](../properties/zero-dimensional.md)
[Hausdorff](../properties/t2.md) space with [finitely many orbits](../properties/finitely-many-orbits.md)
and a [countable homeomorphism group](../properties/countable-homeomorphism-group.md) is finite.

## Proof

Each orbit is countable, so the space $X$ is countable. Let $D$ be the
set of isolated points. Suppose $D$ is infinite. If some infinite subset
of $D$ converges to a point in the sense that every neighbourhood of
the point contains all but finitely many members, discard the limit if
necessary. Every permutation of the remaining set extends by the identity
to a homeomorphism. Indeed, it preserves convergence to the limit, and
every other point outside the set has a neighbourhood missing it.

Otherwise enumerate $X$ as $(x_n)$. Starting with $D$, successively thin
the current infinite set to an infinite subset missing a neighbourhood
of $x_n$. Take one fresh point at each stage. Every point of $X$ has a
neighbourhood meeting only finitely many chosen points, so they form
a closed discrete set. Again every permutation extends by the identity.
Either construction gives uncountably many homeomorphisms. Hence $D$ is finite.

Suppose that $W=X\setminus D$
is nonempty. Enumerate $X$ as $(x_n)$. Starting with $W_0=W$, choose two
disjoint nonempty open subsets $U_n,W_{n+1}$ of $W_n$ with
$x_n\notin\overline{W_{n+1}}$. This is possible by separating two points
of $W_n$ distinct from $x_n$ and separating the second from $x_n$ as well.
Thus the $U_n$ are pairwise disjoint and locally finite.

Each $U_n$ contains a nonempty clopen set, necessarily infinite. Two distinct
points in that set belong to the same orbit. A homeomorphism carrying one
to the other carries a small clopen neighbourhood of the first onto a
disjoint clopen neighbourhood of the second, both inside the set.
Interchange these neighbourhoods by the map and its inverse, fixing
everything else. Local finiteness lets us make these interchanges
independently for any subset of the indices. This again gives uncountably
many homeomorphisms, a contradiction.
