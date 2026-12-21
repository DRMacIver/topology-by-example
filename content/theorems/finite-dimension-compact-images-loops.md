---
name: Local path connectedness and torsion in finite dimension
kind: implication
hypotheses: [semilocally-simply-connected, locally-path-connected, finite-dimensional, aspherical, countably-metacompact, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.Escape.of_loops
---
## Statement

A [semilocally simply connected](../properties/semilocally-simply-connected.md),
[locally path connected](../properties/locally-path-connected.md),
[finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) space that is
[countably metacompact](../properties/countably-metacompact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md) has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

At $x$ choose a path connected open neighbourhood in which all
loops based at $x$ contract in the space. Given two paths in it
with common endpoints, follow the first and return along the second.
Conjugate this loop by a path from $x$ to its starting point.
The conjugate contracts, so the original paths are homotopic in
the space relative to their endpoints. Apply the
[criterion for path homotopies](finite-dimension-compact-images-torsion.md).
$\blacksquare$
