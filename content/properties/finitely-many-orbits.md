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

Having finitely many homeomorphism orbits relaxes [homogeneity](homogeneous.md) from a single orbit to a finite number of topologically distinct types of points. Natural examples include compact [manifolds with boundary](topological-manifold-with-boundary.md) such as the closed unit interval, whose interior points and boundary points form two orbits, as well as graphs with finitely many vertices and edges. It sits between [homogeneity](homogeneous.md) and arbitrary spaces, and interacts closely with [open orbits](open-orbits.md) when studying how symmetry decomposes a space.
