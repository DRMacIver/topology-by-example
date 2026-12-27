---
name: "Crowded refinements from maximal clopen algebras"
kind: general
concerns: {properties: [t2, zero-dimensional, has-isolated-point, extremally-disconnected, resolvable]}
status: lean
lean: TopologyByExample.CrowdedAlgebra.exists_refinement
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md)
[Hausdorff](../properties/t2.md) space without
[isolated points](../properties/has-isolated-point.md)
admits a finer zero-dimensional Hausdorff topology that is
[extremally disconnected](../properties/extremally-disconnected.md),
has only infinite nonempty open sets and gives every dense subset
a dense interior.

## Proof

Start with the Boolean algebra of clopen sets. It has no finite
nonempty member, since a finite open Hausdorff subspace would
give an isolated point. Extend it to a maximal Boolean algebra
$\mathcal B$ with the same restriction by Zorn's lemma. A nonempty
chain of such extensions has its union as an upper bound.
Use $\mathcal B$ as a base. This refines the old topology, so
the new topology is Hausdorff. Basic sets are clopen and every
nonempty open set is infinite.

A set $S$ belongs to $\mathcal B$ whenever every member of
$\mathcal B$ meets each of $S$ and its complement either in
infinitely many points or in none. Indeed, the algebra generated
by adjoining $S$ consists of sets
$$
(U\cap S)\cup(V\setminus S),\qquad U,V\in\mathcal B.
$$
This family contains the old algebra and $S$, and taking
intersections or complements acts separately on the two sides
of the partition. The restriction on finite members is preserved,
so maximality applies.

In particular take $S$ to be the closure of an open set $G$.
Any basic set meeting $S$ meets $G$ in a nonempty open set,
and the complement of $S$ is open. Thus $S$ is clopen.

Finally let $D$ be dense. It meets each nonempty open set in
infinitely many points, since deleting finitely many points leaves
a nonempty open set. Suppose a nonempty open set $G$ misses
$\operatorname{int} D$. Then $S=G\cap D$ has empty interior.
Its complement is dense, and a basic set meeting $S$ meets it
in infinitely many points by applying the preceding observation
to its intersection with $G$. Hence $S$ is clopen, impossible
since it is nonempty with empty interior. $\blacksquare$
