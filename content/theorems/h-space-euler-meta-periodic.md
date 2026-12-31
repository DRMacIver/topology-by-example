---
name: Vanishing Euler characteristic in finite-dimensional meta-Lindelöf H-spaces with finitely many orbits and periodic homeomorphisms
kind: implication
hypotheses: [semilocally-contractible, path-connected, h-space, ~rationally-acyclic, finite-dimensional, meta-lindelof, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.points
lean_proof: "TopologyByExample.HSpaceEuler.points h1 h4 TopologyByExample.Escape.orbit_points"
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) of
[finite dimension](../properties/finite-dimensional.md).
Suppose $X$ is [meta-Lindelöf](../properties/meta-lindelof.md)
and has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

The orbit and dimension hypotheses give
[compact point closures](finite-dimension-orbit-point-closures.md).

A finite family of singular simplices gives a continuous map
from the disjoint union of their domains, a compact second countable
space. For a bound $d$ on the dimension, the
[refinement with compact point closures](finite-dimension-compact-points-refinement.md)
covers the union of their images with multiplicity at most $(d+1)(d+2)$.
The [criterion for H-spaces](h-space-euler-bounded-refinements.md)
therefore applies. $\blacksquare$
