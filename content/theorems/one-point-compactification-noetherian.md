---
name: The Noetherian property and one-point compactifications
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.noetherian, result.noetherian]
status: lean
lean: TopologyByExample.OnePointTransfers.noetherian_transfer
---
## Statement

If $X$ is [Noetherian](../properties/noetherian.md), then the [one-point compactification](../operators/one-point-compactification.md) $X^*$ is Noetherian.

## Proof

A space is Noetherian exactly when every subset is compact. If $X$ is Noetherian, every subset of the extension is the union of a compact subset of $X$ and at most one extra point, hence compact. $\blacksquare$
