---
name: 'Nontrivial stabilizers pass to the one-point compactification of a nonempty space'
kind: transfer
operator: one-point-compactification
conditions: [arg1.nonempty]
clauses:
  - [~arg1.nontrivial-point-stabilizers, result.nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.OstaszewskiFan.onePoint_stabilizers
---
## Statement

Suppose $X$ is nonempty and has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).
Then so does its
[one-point compactification](../operators/one-point-compactification.md).

## Proof

Each homeomorphism of $X$ extends by fixing the added point, since it
and its inverse preserve the closed compact sets. For a point of $X$,
extend a nonidentity homeomorphism fixing that point. For the added
point, use any of these extensions. At least one exists since $X$ is
nonempty. $\blacksquare$
