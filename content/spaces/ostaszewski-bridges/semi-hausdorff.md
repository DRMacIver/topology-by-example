---
value: false
status: lean
lean: TopologyByExample.HalfLineBridges.Example.not_semi_hausdorff
lean_proof: TopologyByExample.HalfLineBridges.Example.not_semi_hausdorff required_pos_diamond
---
## Proof

Let $p$ be the omitted point of the first punctured circle in the
[two-circle construction](../../theorems/two-circle-real-charts.md)
and choose a nonisolated centre $x$. For every open neighbourhood $U$
of $p$ the closure $\overline U$ is a neighbourhood of $x$, as shown
in the [triple intersection argument](../../theorems/two-circle-triple-contact.md).
Thus every regular open neighbourhood of $p$ contains $x$. $\blacksquare$

In particular the space is not [arc connected](../../properties/arc-connected.md), since
[locally orderable arc connected spaces are semi-Hausdorff](../../theorems/arc-connected-locally-orderable-semi-hausdorff.md).
