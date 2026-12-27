---
name: 'Countable dimension and the group factor'
order: 20
status: lean
lean: TopologyByExample.WeakProduct.Switch.mixed_countable_dimensional_iff
---
## Statement

The space $M(G,I,L)$ is
[countable-dimensional](../../../properties/countable-dimensional.md)
if and only if $G$ is countable-dimensional.

## Proof

*From the group to the weak power.* Adjoining the isolated point
adds at most one zero-dimensional piece to a countable cover of
$G$ by such pieces. Now apply the
[countable dimension theorem for weak products](../../../theorems/weak-products-countable-dimension.md).

*From the weak power to the group.* Vary one entry through $G$ at the
centre. Intersect a countable cover by zero-dimensional subspaces
with this copy of $G$. $\blacksquare$
