---
name: An isolated point in every finite support extension
kind: transfer
operator: finite-support-extension
clauses:
  - [result.has-isolated-point]
status: lean
lean: instance
---
## Statement

Every [finite support extension](../operators/finite-support-extension.md)
has an isolated point.

## Proof

The only point with empty support is $v_\varnothing$. Its singleton
has empty trace on $X$ and contains every point whose support lies in
$\varnothing$, so it is open. $\blacksquare$
