---
name: Every subsingleton space is rigid
kind: implication
hypotheses: [subsingleton]
conclusion: rigid
status: lean
lean: TopologyByExample.subsingleton_rigidSpace
---
## Statement

Every space with at most one point is [rigid](../properties/rigid.md).

## Proof

Any autohomeomorphism of a space with at most one point must fix every point, so it coincides with the identity map. $\blacksquare$
