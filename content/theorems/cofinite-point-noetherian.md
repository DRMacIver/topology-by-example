---
name: The Noetherian property and cofinite-point extensions
kind: transfer
operator: cofinite-point
rule: iff-all
property: noetherian
status: lean
lean: TopologyByExample.CofinitePoint.noetherian_transfer
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is [Noetherian](../properties/noetherian.md) if and only if $X$ is Noetherian.

## Proof

A space is Noetherian exactly when every subset is compact. This implies the property for every subspace. If $X$ is Noetherian, every subset of the extension is the union of a compact subset of $X$ and at most one extra point, hence compact. $\blacksquare$
