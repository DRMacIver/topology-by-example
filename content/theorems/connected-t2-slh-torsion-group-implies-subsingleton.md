---
name: Connected Hausdorff strongly locally homogeneous groups with only periodic homeomorphisms are trivial
kind: implication
hypotheses: [connected, t2, strongly-locally-homogeneous, torsion-homeomorphism-group, admits-topological-group-structure]
conclusion: subsingleton
status: lean
lean: TopologyByExample.HomeoGroups.PeriodicGroup.subsingleton
---
## Statement

Suppose a [connected](../properties/connected.md) [Hausdorff](../properties/t2.md)
space is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
and [admits a topological group structure](../properties/admits-topological-group-structure.md).
If its [homeomorphism group is torsion](../properties/torsion-homeomorphism-group.md),
it has [at most one point](../properties/subsingleton.md).

## Proof

Fix a compatible group law on $G$ and suppose $G$ has more than one point.
Then no point is isolated, since an isolated point would be clopen.

We first prove that $G$ is precompact. Otherwise there is an identity
neighbourhood $U$ whose left translates admit no finite subcover.
Choose $x_n$ outside the union of the previous $x_i U$.
Choose a symmetric identity neighbourhood $V$ with $V^4 \subseteq U$.
Each $xV$ meets at most one $x_nV$, since two such intersections would
give $x_i^{-1} x_j \in V^4$ for some $i < j$.

As in the [first-countable case](first-countable-t2-slh-torsion-implies-finite.md),
strong local homogeneity gives a homeomorphism supported in $x_nV$
under which $x_n$ does not return in the first $n$ positive iterates.
Patch these maps together and fix the remaining points. The translates are
disjoint and locally finite, so the map and its inverse locally agree
with finite compositions of homeomorphisms. No positive iterate of this
homeomorphism is the identity, a contradiction.

Precompactness gives a continuous injective homomorphism into the compact
Hausdorff completion of $G$. By the Peter–Weyl theorem, finite-dimensional
continuous unitary representations of this compact group separate points.
Restrict them to $G$. Each element of $G$ has finite order because its
left translation does. Thus every eigenvalue of a representing matrix is
a root of unity, so its trace is algebraic over $\mathbb Q$.

A continuous function on a connected space with values in the countable
set of algebraic numbers is constant. Each representing matrix $A$ therefore
has the trace of the identity. Since $A$ is unitary,
$\operatorname{tr}((A-I)^*(A-I)) = 0$, which says that the sum of the squared
moduli of the entries of $A-I$ is zero. Thus $A=I$, contradicting point
separation. $\blacksquare$
