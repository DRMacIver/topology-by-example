---
name: 'Ultraparacompact spaces have torsion-free homology'
kind: implication
hypotheses: [ultraparacompact]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.UltraparacompactSpace.torsionFree
---
## Statement

Every [ultraparacompact](../properties/ultraparacompact.md) space has
[torsion-free homology](../properties/torsion-free-homology.md).

## Proof

All [positive homology vanishes](ultraparacompact-positive-homology.md).
In degree zero the integral homology group is free abelian on the path
components. $\blacksquare$
