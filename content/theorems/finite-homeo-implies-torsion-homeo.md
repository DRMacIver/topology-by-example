---
name: Finite homeomorphism group implies torsion homeomorphism group
kind: implication
hypotheses:
- finite-homeomorphism-group
conclusion: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_torsionHomeomorphismGroup
---
## Statement

Every space with a [finite homeomorphism group](../properties/finite-homeomorphism-group.md) has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).

## Proof

In a finite group, the powers of any element must repeat by the pigeonhole principle, so every element has finite positive order. $\blacksquare$
