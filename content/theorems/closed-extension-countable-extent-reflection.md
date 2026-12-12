---
name: Countable extent and closed extensions
kind: transfer
operator: closed-extension
clauses:
  - [~result.countable-extent, arg1.countable-extent]
status: lean
lean: TopologyByExample.ClosedExtension.extent_reflect
---
## Statement

If the [closed extension](../operators/closed-extension.md) $X^+$ has [countable extent](../properties/countable-extent.md), then $X$ has countable extent.

## Proof

Take an uncountable subset of $X$. An accumulation point in the extension lies in the closed subspace $X$. Every relative neighbourhood of that point still contains a member of the subset different from the point itself. $\blacksquare$
