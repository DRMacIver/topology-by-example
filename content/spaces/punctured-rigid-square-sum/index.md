---
name: Sum of punctured rigid squares
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: "by nonempty_of_literal (TopologyByExample.PuncturedRigidSquareSum.not_lindelofSpace)"
lean:
  type: TopologyByExample.PuncturedRigidSquareSum.Space
  module: TopologyByExample.Spaces.PuncturedRigidSquareSum
forms:
  subject: the sum of punctured rigid squares
---
## Definition

For each $t \in [0, 1]$ remove the point $(0, t)$ of the left edge of the base square from the
[rigid square](../rigid-square/index.md), and take the topological sum of the continuum many
spaces so obtained.

## Description

This [completely metrizable](completely-metrizable.md), [locally compact](locally-compact.md),
[locally injectively path connected](locally-injectively-path-connected.md) space is [rigid](rigid.md): each summand is
connected, a homeomorphism between two summands extends to a homeomorphism of the rigid square,
and the rigid square has no homeomorphism other than the identity. It has
[cardinality of the continuum](cardinality-c.md) and
[weight at most the continuum](weight-at-most-c.md), but its summands form an uncountable
family of disjoint nonempty open sets, so it does not satisfy the
[countable chain condition](countable-chain-condition.md).
