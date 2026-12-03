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

A point $p \in X$ is a dispersion point if and only if $X$ is connected and
$X \setminus \{p\}$ is [totally disconnected](../properties/totally-disconnected.md).
Because $X$ is hereditarily connected, both $X$ and $X \setminus \{p\}$ are
connected; hence $X \setminus \{p\}$ is totally disconnected if and only if it
has at most one point. Thus $p \in X$ is a dispersion point if and only if
$X \setminus \{p\}$ has at most one point, and such a point $p \in X$ exists if
and only if $X$ has one or two points. $\blacksquare$
