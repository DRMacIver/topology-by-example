---
name: 'Strict Fréchet selection without $\alpha_{1.5}$ in all nonempty countable powers'
order: 3
status: lean
lean: TopologyByExample.Alpha.TowerGroup.countable_power
---
## Statement

For every nonempty countable set $I$, the power $H(B)^I$ is
strictly Fréchet–Urysohn and fails $\alpha_{1.5}$.

## Proof

This power is a subspace of $C_p(B,\mathbb Z/2\mathbb Z)^I$,
which [identifies](../../../theorems/pointwise-target-products.md)
with $C_p(B,(\mathbb Z/2\mathbb Z)^I)$. The target is metrizable
and hence developable, so the [γ property](gamma.md) gives
[strict Fréchet selection](../../../theorems/pointwise-developable-selection.md).
This property [passes to the subspace](../../../theorems/strict-frechet-induced.md).

Constant tuples embed $H(B)$ into its power, with any coordinate
projection as a left inverse. The property $\alpha_{1.5}$ passes
to subspaces, since a selected set lies in the union of the given
rows and convergence to a point in a subspace is unchanged. Thus
[its failure in the group](../alpha-1-5.md) gives failure in the
power. $\blacksquare$
