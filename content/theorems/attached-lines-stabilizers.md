---
name: "Point stabilizers after attaching lines"
kind: transfer
operator: attached-lines
clauses:
  - [result.nontrivial-point-stabilizers]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.AttachedLines.nontrivial_stabilizers
---
## Statement

If $X$ has at least two points, then $L(X)$ with
[attached lines](../operators/attached-lines.md) has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

For any given point choose an attached line missing it. Reflect that
line through its origin and fix all the other lines. This involution
is continuous since it is continuous on every line and fixes the
zero section pointwise. $\blacksquare$
