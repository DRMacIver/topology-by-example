---
name: Singular homology of cocountable copies
kind: general
concerns:
  operators: [cocountable-copies]
  properties: [acyclic, rationally-acyclic, torsion-free-homology, finitely-generated-homology, euler-characteristic-zero]
status: lean
lean: TopologyByExample.CocountableCopies.homology
---
## Statement

The central inclusion $c:X\to E(X)$ into the space of
[cocountable copies](../operators/cocountable-copies.md) induces an
isomorphism on singular homology in every degree over every commutative ring.

## Proof

Write $q$ for the projection forgetting the index. Each singular simplex
has separable domain, so
[composition with $q$](cocountable-copies-projection.md) takes it to
a singular simplex in $X$. This commutes with taking faces, hence with
the boundary. Any chain bounding a central cycle therefore projects to
a chain bounding the original cycle in $X$. This proves injectivity.

Every class in $E(X)$ [comes from a separable subspace](separable-support-singular-homology.md)
$S$. There $q$ is continuous. The inclusion $S\to E(X)$ is homotopic to
$c\circ q|_S$ by switching to the central copy at the final instant,
since every open set containing a central point contains all its mates.
Thus the class comes from $X$. $\blacksquare$
