---
name: Countable dispersion sets and closed extensions
kind: transfer
operator: closed-extension
clauses:
  - [~result.has-countable-dispersion-set, arg1.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.ClosedExtension.dispersion_transfer
---
## Statement

If the [closed extension](../operators/closed-extension.md) $X^+$ has [a countable dispersion set](../properties/has-countable-dispersion-set.md), then $X$ has a countable dispersion set.

## Proof

Intersect a countable dispersion set with the old space. Its complement there is a subspace of a totally disconnected space, hence totally disconnected. $\blacksquare$
