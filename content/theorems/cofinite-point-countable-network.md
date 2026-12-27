---
name: Countable networks in cofinite-point extensions
kind: transfer
operator: cofinite-point
rule: iff-all
property: countable-network
status: lean
lean: TopologyByExample.CofinitePoint.countableNetwork_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$
has a [countable network](../properties/countable-network.md) if and only
if $X$ has one.

## Proof

A countable network for $X$ becomes a network for $E(X)$ on adjoining
the singleton consisting of the extra point. Conversely, intersect each
member of a countable network for $E(X)$ with $X$. Every open subset of
$X$ is a union of these traces, as required. $\blacksquare$
