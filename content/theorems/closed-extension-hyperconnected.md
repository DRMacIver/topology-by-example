---
name: A closed extension is hyperconnected
kind: transfer
operator: closed-extension
clauses:
  - [result.hyperconnected]
status: lean
lean: TopologyByExample.ClosedExtension.instPreirreducibleSpace
---
## Statement

$X^+$ is [hyperconnected](../properties/hyperconnected.md).

## Proof

Every nonempty open subset of $X^+$ contains $p$, so any two of them meet. $\blacksquare$
