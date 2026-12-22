---
name: "Testing first homology by embedded circles in a weak Hausdorff space"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, trivial-first-homology], spaces: [circle]}
status: lean
lean: TopologyByExample.DendriteCriteria.weak_trivial_iff
---
## Statement

In a [weak Hausdorff](../properties/weak-hausdorff.md) space $X$ of
[dimension at most one](../properties/dim-at-most-one.md),
[first integral homology vanishes](../properties/trivial-first-homology.md)
if and only if $X$ contains no copy of the [circle](../spaces/circle/index.md).

## Proof

A continuous injection of a circle is an embedding since its image
is [Hausdorff](weak-hausdorff-compact-hausdorff-image.md).
It [injects](weak-hausdorff-circle-homology-injection.md)
$\mathbb Z=H_1(S^1;\mathbb Z)$ into $H_1(X;\mathbb Z)$.
Conversely, if there is no circle, all fundamental groups are
[trivial](weak-hausdorff-no-circle-homotopy.md). They are therefore
[finite and torsion-free](finite-fundamental-group-torsion-free-fundamental-group-implies-trivial-first-homology.md),
so first homology vanishes. $\blacksquare$
