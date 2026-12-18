---
name: Biconnected spaces have torsion-free homology
kind: implication
hypotheses: [biconnected]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.BiconnectedSpace.torsionFreeHomology
---
## Statement

Every [biconnected](../properties/biconnected.md) space has
[torsion-free homology](../properties/torsion-free-homology.md).

## Proof

The [positive integral singular homology groups vanish](biconnected-positive-singular-homology.md).
In degree zero the homology is free abelian on the path components,
since boundaries of paths identify precisely the points in a common
path component. Hence it too has no torsion. $\blacksquare$
