---
name: 'Homotopy and homology of plane sets with empty interior'
kind: general
concerns: {properties: [aspherical, torsion-free-homology, torsion-free-fundamental-group]}
status: lean
lean: TopologyByExample.curveGroups_of_emptyInterior
---
## Statement

Let $S\subseteq\mathbb C$ have empty interior. Its fundamental groups
and integral singular homology are torsion-free. All homotopy groups
and integral singular homology groups in degrees at least two vanish.

## Proof

Every compact subset of $S$ has
[dimension at most one](../families/filled-quadratic-julia-sets/results/dimension.md)
by the grid argument there. For a sphere map in dimension at least two
or a nullhomotopy of a positive power of a loop, take its compact image, including the original loop
in the second case. This is a compact metric space of dimension at
most one. Apply [asphericity](weak-hausdorff-dimension-one-aspherical.md) or
[torsion-freeness of fundamental groups](weak-hausdorff-dimension-one-torsion-free.md)
there and compose with the inclusion into $S$.

Every continuous map from a compact first-countable Hausdorff space into $S$
also factors through its compact image. Thus the
[compact factorisation criterion](compact-test-curve-homology.md)
gives both homology conclusions. $\blacksquare$
