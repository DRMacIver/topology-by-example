---
name: Infinitely generated first homology
status: lean
lean: TopologyByExample.CofiniteSuspension.not_moduleFinite
order: 1
---
## Statement

The [cofinite naturals with two excluded points](../index.md) have
infinitely generated first integral homology.

## Proof

The two [path connected](../path-connected.md) open sets $D\cup\{a\}$ and
$D\cup\{b\}$ cover the space. Their intersection $D$ is countably infinite
and $T_1$, so [every path in it is constant](../../../theorems/countable-t1-paths-constant.md).
It therefore has infinitely many path components. Apply the
[obstruction from the overlap](../../../theorems/infinitely-many-path-components-in-overlap.md)
with $R=\mathbb Z$. $\blacksquare$
