---
name: 'Door spaces have torsion-free homology'
kind: implication
hypotheses: [door]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.DoorSpace.torsionFreeHomology
---
## Statement

Every [door](../properties/door.md) space has
[torsion-free homology](../properties/torsion-free-homology.md).

## Proof

All [positive singular homology groups vanish](door-positive-singular-homology.md).
In degree zero the integral homology is free abelian on the path components. $\blacksquare$
