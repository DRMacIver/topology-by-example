---
name: The Kolmogorov quotient of the rational tree
kind: general
concerns:
  properties: [t0, homogeneous]
  spaces: [rational-tree, reduced-rational-tree]
  operators: [kolmogorov-quotient]
status: lean
lean: TopologyByExample.RationalTree.quotientHomeomorph
---
## Statement

Forgetting all labels above the current level identifies the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) of the
[rational tree](../spaces/rational-tree/index.md) with the
[tree of rational choices](../spaces/reduced-rational-tree/index.md).

## Proof

Two points of different levels are distinguished by the open tail
beginning at the larger level. At the same level, a difference in
an earlier label separates the two by disjoint sectors, and a
difference in the current label separates them by disjoint rational
intervals. Later labels never enter a neighbourhood test.

Thus truncation identifies exactly the topologically indistinguishable
pairs. It is continuous since the inverse image of a sector is a
basic open set in the original tree. Padding a finite history with
zeros also pulls basic open sets back to sectors. It therefore
induces the continuous inverse on the quotient. $\blacksquare$
