---
name: "σ-closed-discrete spaces are Q-spaces"
kind: implication
hypotheses: [sigma-closed-discrete]
conclusion: every-subset-gdelta
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.isGδ
---
## Statement

Every [σ-closed-discrete](../properties/sigma-closed-discrete.md) space
is a [Q-space](../properties/every-subset-gdelta.md).

## Proof

The [traces on the closed discrete subspaces](sigma-closed-discrete-all-subsets-gdelta.md)
express the complement of each set as a countable union of closed sets. $\blacksquare$
