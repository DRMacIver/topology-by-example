---
name: Dispersion points in hereditarily connected spaces
kind: general
concerns: {properties: [hereditarily-connected, has-dispersion-point]}
status: lean
lean: TopologyByExample.hasDispersionPoint_iff_finite_card_le_two
---
## Statement

A [hereditarily connected](../properties/hereditarily-connected.md) space $X$
has a [dispersion point](../properties/has-dispersion-point.md) if and only if
it has one or two points.

## Proof

For each $p\in X$, the complement of $p$ is connected by hereditary connectedness.
It is therefore totally disconnected exactly when it has at most one point. Since
$X$ is connected, $p$ is then a dispersion point. Such a point exists precisely
when $X$ has one or two points. $\blacksquare$
