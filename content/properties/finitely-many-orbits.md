---
name: Finitely many homeomorphism orbits
aliases: [almost homogeneous, finitely many orbits]
role: secondary
lean: TopologyByExample.FinitelyManyOrbitsSpace X
lean_invariant: TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff
forms:
  noun: finitely many homeomorphism orbits
  predicate: has finitely many homeomorphism orbits
  negation: does not have finitely many homeomorphism orbits
  plural: have finitely many homeomorphism orbits
  plural_negation: do not have finitely many homeomorphism orbits
---
## Definition

A space $X$ has **finitely many homeomorphism orbits** if the action of
$\mathrm{Homeo}(X)$ on $X$ partitions $X$ into finitely many orbits, where two
points $x, y \in X$ lie in the same orbit when there exists an autohomeomorphism
$h \colon X \to X$ with $h(x) = y$.

Equivalently, there exists a finite subset $S \subseteq X$ meeting every orbit of
$\mathrm{Homeo}(X)$. Every [homogeneous](homogeneous.md) space and every
[finite](finite.md) space has finitely many homeomorphism orbits.

## Motivation

In a [homogeneous](../theorems/homogeneous-implies-finitely-many-orbits.md) space all points are alike under autohomeomorphisms. Here there may be several kinds of point, but only finitely many. The [unit interval](../spaces/unit-interval/index.md) has two kinds, the endpoints and the interior points. Every [door space](../theorems/door-implies-finitely-many-orbits.md) has finitely many orbits, and so does every [compact space with open orbits](../theorems/open-orbits-compact-implies-finitely-many-orbits.md). A [rigid](../theorems/finitely-many-orbits-rigid-implies-finite.md) space has finitely many orbits only when it is finite.
