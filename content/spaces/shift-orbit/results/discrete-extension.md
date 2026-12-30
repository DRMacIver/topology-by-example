---
name: 'Arbitrary bijections of discrete subsets extend'
order: 7
status: lean
lean: TopologyByExample.ShiftOrbit.extend_discrete
---
## Statement

Every bijection of one discrete subset of $X$ onto another is the
restriction of an autohomeomorphism.

## Proof

The space is crowded and $T_1$, so every discrete subset is
nowhere dense. By [nodec](../nodec.md) it is closed. The
[discrete extension theorem](../../../theorems/homogeneous-countable-discrete-extension.md)
applies since the space is also
[countable](../countable.md), [homogeneous](../homogeneous.md)
and [zero-dimensional](../zero-dimensional.md). $\blacksquare$
