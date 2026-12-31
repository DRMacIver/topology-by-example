---
name: Torsion-free fundamental groups from semilocal contractions in finite-dimensional R₀ spaces
kind: implication
hypotheses: [semilocally-contractible, r0, finite-dimensional, aspherical, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_compact_points
lean_proof: >-
  TopologyByExample.Escape.of_compact_points
  (fun _ ↦ isCompact_closure_singleton)
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1)
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[meta-Lindelöf](../properties/meta-lindelof.md). Suppose $X$ is [$R_0$](../properties/r0.md).
If $X$ is [semilocally contractible](../properties/semilocally-contractible.md),
then it has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The closure of a point consists of points topologically
indistinguishable from it. Any open set containing the point covers
its closure, so the closure is compact.

At each point take the interior of a neighbourhood whose inclusion is
nullhomotopic. Every loop there contracts in the whole space, also as
a based loop by change of basepoint along the contraction. Thus paths
with the same endpoints there are homotopic in the whole space
relative to those endpoints. Apply the
[path homotopy criterion](finite-dimension-compact-points-torsion.md). $\blacksquare$
