---
name: 'Every bijection between discrete subsets extends to a homeomorphism'
order: 7
status: lean
lean: TopologyByExample.ShiftOrbit.extend_discrete
---
## Statement

Every bijection from one discrete subset of $X$ onto another is the
restriction of a homeomorphism of $X$ onto itself.

## Proof

The space is crowded and $T_1$, so every discrete subset is
nowhere dense. By [nodec](../nodec.md) it is closed. The
[discrete extension theorem](../../../theorems/homogeneous-countable-discrete-extension.md)
applies since the space is also
[countable](../countable.md), [homogeneous](../homogeneous.md)
and [zero-dimensional](../zero-dimensional.md). $\blacksquare$
