---
name: Normality of pseudonormal Lindelöf spaces under periodic homeomorphisms
kind: implication
hypotheses: [finitely-many-orbits, torsion-homeomorphism-group, pseudonormal, lindelof]
conclusion: normal
status: lean
lean: TopologyByExample.OrbitMinima.normal
---
## Statement

Every [Lindelöf](../properties/lindelof.md),
[pseudonormal](../properties/pseudonormal.md) space with
[finitely many orbits](../properties/finitely-many-orbits.md)
and a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [normal](../properties/normal.md).

## Proof

Each singleton closure contains the closure of a
[minimal specialisation](torsion-finite-orbits-minimal-specialisation.md),
a nonempty [finite set](torsion-finite-orbits-pseudonormal-compact-closures.md)
of indistinguishable points.

For disjoint nonempty closed sets $A,B$, the
[minimal closed set argument](minimal-closed-set-separation.md) provides
each point of $A$ with an open neighbourhood whose closure misses $B$.
Exchanging the roles of $A$ and $B$ gives the same for $B$.
The [Lindelöf separation argument](lindelof-submetacompact-pseudonormal-torsion-homeomorphism-group-implies-normal.md)
now gives disjoint open neighbourhoods by taking countable subcovers and
removing finitely many opposite closures at each step.
If either set is empty the separation is immediate. $\blacksquare$
