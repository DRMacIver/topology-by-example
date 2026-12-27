---
name: 'The compact-open group criterion'
order: 39
when: [hausdorff]
status: lean
lean: TopologyByExample.EscapingTraces.Data.compact_open
---
## Statement

For Hausdorff $X$, the compact-open topology on the homeomorphism
group of $Y$ makes it a topological group if and only if $X$ is
compact.

## Proof

*Sufficiency.* When $X$ is compact, $Y$ is
[compact](compact.md) and [Hausdorff](../values/t2.md).
Use the [compact Hausdorff theorem](../../../theorems/compact-t2-implies-compact-open-homeo-group.md).

*Necessity.* The integers are dense and isolated, and every
infinite subset contains a [convergent sequence](subsequences.md)
of distinct points. Thus the
[compact-open criterion](../../../theorems/dense-isolated-compact-open-group.md)
forces $Y$ to be compact. Its closed subspace $X$ is compact. $\blacksquare$
