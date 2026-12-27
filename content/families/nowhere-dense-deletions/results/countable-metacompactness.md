---
name: 'Countable metacompactness and the continuum'
order: 30
status: lean
lean: TopologyByExample.ThinDeletion.meta_bound
when: [polish, uncountable]
---
## Statement

For uncountable Polish $X$, the refinement $X_\kappa$ is
[countably metacompact](../../../properties/countably-metacompact.md)
if and only if $\mathfrak c\le\kappa$.

## Proof

*At or above the continuum.* The refinement is a
[$G_\delta$ space](gdelta.md), which gives
[countable metacompactness](../../../theorems/gdelta-space-implies-countably-metacompact.md).

*Below the continuum.* The countable dense subset of a
nowhere dense Cantor copy used in the
[$G_\delta$ obstruction](gdelta.md) is
[closed discrete](closed-discrete.md) in $X_\kappa$.
Its points are $G_\delta$ since their original countable
neighbourhood bases still consist of open sets with singleton
intersection. Countable metacompactness would make the whole
[set a $G_\delta$](../../../theorems/countable-closed-discrete-gdelta.md),
contrary to the obstruction. $\blacksquare$
