---
name: 'Every compact set lies in a finite block'
order: 8
status: lean
lean: TopologyByExample.Alpha.CompactDual.bounded
---
## Statement

Every compact subset of the [group $G$](../index.md) is contained
in $K_E$ for some finite set $E$ of row indices.

## Proof

The group is Hausdorff as a subgroup of a product of discrete groups.
It is [$k$-Rothberger](../k-rothberger.md), hence
[$k$-Menger](../../../theorems/k-rothberger-implies-k-menger.md),
[$k$-Lindelöf](../../../theorems/k-menger-implies-k-lindelof.md)
and [Lindelöf](../../../theorems/k-lindelof-implies-lindelof.md).
It has [countable tightness](../../../properties/countable-tightness.md)
since [strict selection](../strictly-frechet-urysohn.md) applied
to a constant sequence of sets gives a sequence converging to
any prescribed point of their closure.

Each $K_E$ is a compact subgroup. Every countable subset of a compact
set [lies in some $K_E$](capture.md). The
[countable test for compact subgroups](../../../theorems/compact-subgroups-countable-test.md)
therefore puts the whole compact set in a single $K_E$.
$\blacksquare$
