---
name: Strongly locally homogeneous T₁ spaces with a torsion homeomorphism group have finitely many orbits
kind: implication
hypotheses: [t1, strongly-locally-homogeneous, torsion-homeomorphism-group]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.finitelyManyOrbits_of_slh_torsion
---
## Statement

Every [T₁](../properties/t1.md) [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) has
[finitely many orbits](../properties/finitely-many-orbits.md) under its homeomorphism group.

## Proof

Strong local homogeneity makes every orbit open. Suppose there are infinitely many orbits and
assign a different orbit $O_n$ with a representative $x_n$ to each positive integer $n$.
Within $O_n$ one can find a homeomorphism, fixing everything outside $O_n$, under which $x_n$
does not return to itself in the first $n$ steps, unless $x_n$ is isolated. Since the orbits
are open and pairwise disjoint, these maps combine into one homeomorphism of the space. If it
had period $m$, both $x_m$ and $x_{m+1}$ would have to be isolated. But in a T₁ space two
isolated points can be interchanged by a homeomorphism, so they would lie in the same orbit,
a contradiction. $\blacksquare$
