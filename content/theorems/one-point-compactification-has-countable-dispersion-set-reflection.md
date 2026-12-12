---
name: Countable dispersion sets and one-point compactifications
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.has-countable-dispersion-set, arg1.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.OnePointTransfers.dispersion_transfer
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$ has [a countable dispersion set](../properties/has-countable-dispersion-set.md), then $X$ has a countable dispersion set.

## Proof

Intersect a countable dispersion set with the old space. Its complement there is a subspace of a totally disconnected space, hence totally disconnected. $\blacksquare$
