---
name: Torsion-free fundamental groups from semilocal contractions in finite-dimensional spaces with periodic homeomorphisms and finitely many orbits
kind: implication
hypotheses: [semilocally-contractible, torsion-homeomorphism-group, finitely-many-orbits, finite-dimensional, aspherical, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_compact_points
lean_proof: >-
  TopologyByExample.Escape.of_compact_points
  TopologyByExample.Escape.orbit_points
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1)
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[meta-Lindelöf](../properties/meta-lindelof.md). Suppose $X$ has
a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ is [semilocally contractible](../properties/semilocally-contractible.md),
then it has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The orbit and dimension hypotheses give
[compact point closures](finite-dimension-orbit-point-closures.md).

At each point take the interior of a neighbourhood whose inclusion is
nullhomotopic. Every loop there contracts in the whole space, also as
a based loop by change of basepoint along the contraction. Thus paths
with the same endpoints there are homotopic in the whole space
relative to those endpoints. Apply the
[path homotopy criterion](finite-dimension-compact-points-torsion.md). $\blacksquare$
