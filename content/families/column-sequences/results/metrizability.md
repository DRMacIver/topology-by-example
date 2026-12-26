---
name: 'Metrizability and bounded heights'
order: 13
status: lean
lean: TopologyByExample.ColumnSequences.Data.metrizable_iff
---
## Statement

The space is metrizable if and only if the heights have a common
eventual bound.

## Proof

*Sufficiency.* Use the [countable cover](discrete-cover.md) by the
tips, the individual points of $Q$, and the levels of terms. Each
singleton piece has a locally finite expansion consisting of the whole
space. Expand a level by the open singletons of its terms. These are
locally finite since the level is closed discrete.

A common bound gives [disjoint open sets](bound.md) $W,V$ containing
$Q,Y$, respectively. Expand the tips by $T_i(0)\cap V$. These open
sets form a discrete family. Points of $Q$ have $W$ as a neighbourhood
missing all of them, and each other point lies in a $T_i(0)$ meeting
at most one. Apply the
[metrization theorem for locally finite expansions](../../../theorems/metrizable-locally-finite-expansions.md)
to this [first countable](../values/first-countable.md)
[regular Hausdorff space](../values/moore-space.md).

*Necessity.* A metrizable space is normal. It therefore separates
the [closed set $Q$](bottom.md) from the [closed set $Y$](tips.md),
which [gives the bound](bound.md). $\blacksquare$
