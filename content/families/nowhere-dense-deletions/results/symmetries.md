---
name: 'Homeomorphisms lift and descend'
order: 9
status: lean
lean: TopologyByExample.ThinDeletion.lift_and_descend
---
## Statement

Every homeomorphism $X\to Y$ acts as a homeomorphism
$X_\kappa\to Y_\kappa$. For regular $X,Y$ the converse holds.

## Proof

*Lifting.* A homeomorphism transports open sets to open sets and
nowhere dense sets to nowhere dense sets. It also preserves sizes,
so both directions take basic sets to basic sets.

*Descending.* A homeomorphism of the refinements gives a continuous
map $X_\kappa\to Y$ by composing with the identity $Y_\kappa\to Y$.
By [regularity of the target](continuous.md) the same function
$X\to Y$ is continuous. Exchange $X$ and $Y$ and apply the argument
to the inverse. $\blacksquare$
