---
name: Retracting the rational tree onto its reduced form
kind: general
concerns:
  properties: [contractible, t0]
  spaces: [rational-tree, reduced-rational-tree]
  operators: [kolmogorov-quotient]
status: lean
lean: TopologyByExample.RationalTree.deformation
---
## Statement

The [rational tree](../spaces/rational-tree/index.md) has a strong
deformation retraction onto the copy of the
[tree of rational choices](../spaces/reduced-rational-tree/index.md)
with zeros above the current level.

## Proof

The [truncation and padding maps](rational-tree-quotient.md)
are continuous. Their composite on the rational tree leaves points of
the indicated copy fixed, and its value at each point belongs to exactly
the same open sets as that point. The
[relative homotopy by specialisation](specialization-relative-homotopy.md)
gives the deformation. $\blacksquare$
