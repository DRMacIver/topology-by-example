---
name: 'The strong Choquet game at the two extreme bounds'
order: 41
status: lean
lean: TopologyByExample.ThinDeletion.choquet_extremes
---
## Statement

Suppose $X$ is [completely metrizable](../../../properties/completely-metrizable.md).
If $\kappa\le\aleph_0$ or $|X|\le\kappa$, then $X_\kappa$
is [strongly Choquet](../../../properties/strongly-choquet.md).

## Proof

Apply the [closed cover criterion for ideal refinements](../../../theorems/closed-cover-ideal-strongly-choquet.md).

*Countable deletions.* Each deletion is covered by its singletons.
These are closed in $X$ and are allowed deletions by heredity.

*Unrestricted deletions.* At $|X|\le\kappa$ the bound
[allows all nowhere dense sets](comparison.md). The closure in
$X$ of each deletion is still nowhere dense and gives the required
closed cover on its own. $\blacksquare$
