---
name: Locally arc connected spaces are locally path connected
kind: implication
hypotheses: [locally-arc-connected]
conclusion: locally-path-connected
status: lean
lean: instance
references: []
---
## Statement

Every [locally arc connected](../properties/locally-arc-connected.md) space is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Every arc connected set is path connected. Thus a basis of open arc connected sets is a basis of open path connected sets. $\blacksquare$
