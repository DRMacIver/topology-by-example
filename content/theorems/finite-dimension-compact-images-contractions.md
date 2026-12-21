---
name: Semilocal contractions and torsion in finite dimension
kind: implication
hypotheses: [semilocally-contractible, finite-dimensional, aspherical, countably-metacompact, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_paths
lean_proof: >-
  TopologyByExample.Escape.of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1)
---
## Statement

A [semilocally contractible](../properties/semilocally-contractible.md),
[finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) space that is
[countably metacompact](../properties/countably-metacompact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md) has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

At each point take the interior of a neighbourhood whose inclusion
is nullhomotopic. The homotopy takes any two paths with the same
endpoints there to the same constant path. Their endpoints follow
the same tracks, so both paths represent the first track followed
by the reverse of the second in the fundamental groupoid.
The [criterion for path homotopies](finite-dimension-compact-images-torsion.md)
applies. $\blacksquare$
