---
name: Finite spaces have a finite homeomorphism group
kind: implication
hypotheses:
- finite
conclusion: finite-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.finite_finiteHomeomorphismGroup
---
## Statement

Every [finite](../properties/finite.md) space has a [finite homeomorphism group](../properties/finite-homeomorphism-group.md).

## Proof

The homeomorphism group embeds into the finite symmetric group of all bijections of the underlying finite set. $\blacksquare$
