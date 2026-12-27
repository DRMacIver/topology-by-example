---
name: 'Convergence to lower bounds'
order: 17
status: lean
lean: TopologyByExample.RayPowers.sequentially_compact_iff
---
## Statement

The power $X$ is [sequentially compact](../../../properties/sequentially-compact.md)
if and only if every countable subset of $A$ is bounded below.

## Proof

*Lower bounds give convergence.* Given a sequence in $X$, choose
a lower bound for its values at each coordinate. Every open
neighbourhood of the resulting point contains the whole sequence
by [specialisation](specialisation.md).

*Sequential compactness gives lower bounds.* It implies
[countable compactness](../../../theorems/sequentially-compact-implies-countably-compact.md).
Apply the [countable compactness criterion](countable-compact.md). $\blacksquare$
