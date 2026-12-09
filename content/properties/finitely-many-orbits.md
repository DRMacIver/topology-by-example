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
