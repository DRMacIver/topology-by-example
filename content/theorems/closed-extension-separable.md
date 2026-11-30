---
name: A closed extension is separable
kind: transfer
operator: closed-extension
clauses:
  - [result.separable]
status: lean
lean: instance
---
## Statement

For every space $X$, the closed extension $X^+$ is
[separable](../properties/separable.md).

## Proof

The set $\{p\}$ is countable, and it is dense, by the theorem that
[the new point of a closed extension is dense](closed-extension-point-dense.md).
$\blacksquare$
