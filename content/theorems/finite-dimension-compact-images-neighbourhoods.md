---
name: Simply connected neighbourhoods and torsion in finite dimension
kind: implication
hypotheses: [weakly-locally-simply-connected, finite-dimensional, aspherical, countably-metacompact, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_paths
lean_proof: >-
  TopologyByExample.Escape.of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1)
---
## Statement

A [weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) space that is
[countably metacompact](../properties/countably-metacompact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md) has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

At each point take the interior of a simply connected neighbourhood.
Any two paths there with the same endpoints are homotopic relative
to those endpoints in the larger neighbourhood, hence in the space.
Apply the [criterion for path homotopies](finite-dimension-compact-images-torsion.md).
$\blacksquare$
