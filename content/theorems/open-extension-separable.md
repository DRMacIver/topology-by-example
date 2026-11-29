---
name: An open extension is separable
kind: transfer
operator: open-extension
clauses:
  - [result.separable]
status: lean
lean: instance
---
## Statement

For every space $X$, the open extension $X^+$ is
[separable](../properties/separable.md).

## Proof

The set $\{p\}$ is countable, and it is dense, by the theorem that
[the new point of an open extension is dense](open-extension-point-dense.md).
$\blacksquare$
