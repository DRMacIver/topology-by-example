---
name: Paths ending at a limit
order: 1
status: lean
lean: TopologyByExample.MixedLimits.isolated_path
---
## Statement

Any continuous path ending at one of the four limits is constant.

## Proof

The inverse image of that limit is closed, since the limit is a closed
point. It is open as well. Around each time mapping to the limit, take a
connected neighbourhood mapping into the open complement of $p$.
Its image is a singleton because this complement is
[totally disconnected](../has-dispersion-point.md). The inverse image
is therefore the whole interval. $\blacksquare$
