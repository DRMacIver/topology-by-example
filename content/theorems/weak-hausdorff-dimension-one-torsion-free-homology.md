---
name: "Torsion-free integral homology in weak Hausdorff spaces of dimension at most one"
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CurveHomology.torsionFree
references:
  - {source: eda-kawamura-2000, locator: "Theorem 2.1", note: "The one-dimensional normal Hausdorff case."}
---
## Statement

Every [weak Hausdorff](../properties/weak-hausdorff.md) space of
[dimension at most one](../properties/dim-at-most-one.md) has
[torsion-free integral singular homology](../properties/torsion-free-homology.md).

## Proof

Any continuous map from a compact Hausdorff space factors through its
image. This image is [Hausdorff](weak-hausdorff-compact-hausdorff-image.md)
and closed, hence has dimension at most one. Indeed one can extend a
finite open cover to the ambient space by adding the complement of the
image, then restrict a shrinking to the image. The
[compact factorisation criterion](compact-test-curve-homology.md)
applies. $\blacksquare$
