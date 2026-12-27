---
name: 'Submetrizability of the labels'
order: 17
when: [rich]
status: lean
lean: TopologyByExample.FibrePatches.Carrier.submetrizable_iff
---
## Statement

The carrier is submetrizable if and only if $Y$ is submetrizable.

## Proof

*Sufficiency.* If $g$ is a continuous injection of $Y$ into a
metrizable space, use the two [continuous coordinates](coordinates.md)
to map $x\in K$ to $(p(x),g(q(x)))$. This is a continuous injection
into a metrizable product.

*Necessity.* A coarser metric gives a zero-set diagonal on $K$.
By [countable extent of the square](square.md) and the
[zero-set theorem](../../../theorems/square-extent-zero-diagonal.md)
there is a continuous injection of $K$ into a second countable
metrizable space. On some full fibre this injection is
[continuous in the labels](continuity.md). It gives a continuous
injection of $Y$ into that space. $\blacksquare$
