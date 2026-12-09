---
name: Acyclic spaces have torsion-free homology
kind: implication
hypotheses:
- acyclic
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CWComplexes.acyclic_torsionFreeHomology
---
## Statement

Every [acyclic](../properties/acyclic.md) space has [torsion-free homology](../properties/torsion-free-homology.md).

## Proof

Because $X$ is path-connected, $H_0(X; \mathbb{Z}) \cong \mathbb{Z}$ is torsion-free, and every positive-degree integral homology group vanishes. $\blacksquare$
