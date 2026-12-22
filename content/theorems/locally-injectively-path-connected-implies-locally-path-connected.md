---
name: Locally injectively path connected spaces are locally path connected
kind: implication
hypotheses: [locally-injectively-path-connected]
conclusion: locally-path-connected
status: lean
lean: instance
references: []
---
## Statement

Every [locally injectively path connected](../properties/locally-injectively-path-connected.md) space is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Every injectively path connected set is path connected. Thus a basis of open injectively path connected sets is a basis of open path connected sets. $\blacksquare$
