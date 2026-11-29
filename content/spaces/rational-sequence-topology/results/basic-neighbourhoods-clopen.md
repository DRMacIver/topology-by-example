---
name: Basic neighbourhoods are open and closed
status: lean
lean: TopologyByExample.RationalSequence.isClopen_basicNhd
order: 3
---
## Statement

Every basic neighbourhood $B(x, n)$ is both open and closed.

## Proof

It is open (see the definition), and it is compact, since the
[basic neighbourhoods are compact](basic-neighbourhoods-compact.md). The space is
[Hausdorff](../t2.md), and a compact subset of a Hausdorff space is closed.
$\blacksquare$
