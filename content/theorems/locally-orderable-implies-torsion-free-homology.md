---
name: Locally orderable spaces have torsion-free integral homology
kind: implication
hypotheses: [locally-orderable]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.LocalOrderHomology.torsionFree
---
## Statement

Every [locally orderable](../properties/locally-orderable.md) space
has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

The interiors of orderable neighbourhoods give an open cover by
[generalized ordered spaces](../properties/go-space.md), as every
subspace of a linearly ordered space is generalized ordered.

A generalized ordered space has trivial fundamental groups, since
they are both [finite](go-space-implies-finite-fundamental-group.md)
and [torsion-free](go-space-implies-torsion-free-fundamental-group.md).
The [higher homotopy groups](go-space-implies-aspherical.md)
vanish as well, so its
[positive homology vanishes](trivial-positive-homotopy-implies-trivial-positive-homology.md).

Every finite union of members of the cover has torsion-free homology
by induction. Indeed the empty union has zero homology, and each new
member intersects the previous union in another generalized ordered
space. The [open union theorem](open-cover-torsion-free-homology.md)
therefore applies. Every compact subset lies in such a finite union,
so the [compact set test](compact-test-torsion-free-homology.md)
concludes the proof. $\blacksquare$
