---
name: Rationally acyclic finite $T_0$ spaces have the fixed-point property
kind: implication
hypotheses: [finite, t0, rationally-acyclic]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace
lean_proof: TopologyByExample.FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace X
---
## Statement

Every [rationally acyclic](../properties/rationally-acyclic.md)
[finite](../properties/finite.md) [$T_0$ space](../properties/t0.md)
has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Order $X$ by $x \leq y$ if $x \in \overline{\{y\}}$. The open sets
are the upper sets, since each point has a least open neighbourhood
consisting of the points above it. Form the simplicial complex $K(X)$
whose simplices are the nonempty chains of $X$.

*Comparing homology.* A point of $|K(X)|$ has barycentric coordinates
supported on a chain. Send it to the greatest point of its support.
The resulting map $q$ to $X$ is continuous. For an open set $U$, its
inverse image consists of the points having a positive coordinate
at some vertex in $U$. This inverse image deformation retracts onto
$|K(U)|$ by scaling the coordinates outside $U$ down to zero and
renormalising the sum to one throughout. The map on $|K(U)|$ is the
same construction for $U$.

The map $q$ induces an isomorphism in rational singular homology by
induction on $|X|$. This holds for the empty space and whenever $X$
has a least point $a$. In the latter case $K(X)$ is a cone and $X$
contracts by using the identity up to the last instant and then the
constant map at $a$, since the only open neighbourhood of $a$ is $X$.
Otherwise there are two distinct minimal points. The complements of
their singletons form a cover by two proper open sets. For each of
these sets and their intersection the map from its inverse image
induces an isomorphism by the deformation retraction and induction.
The Mayer–Vietoris sequences for the cover and its inverse image now
give the assertion by the five lemma.

*Finding a fixed point.* Thus $|K(X)|$ is a rationally acyclic compact
CW-complex and [has the fixed-point property](cw-compact-rationally-acyclic-implies-fixed-point-property.md).
A continuous self-map $f$ of $X$ preserves the order, so it induces
a simplicial self-map of $K(X)$. Take a fixed point of the resulting map
on $|K(X)|$. Its support is a nonempty finite chain carried onto itself
by $f$. The greatest point of this chain is fixed by $f$. $\blacksquare$
