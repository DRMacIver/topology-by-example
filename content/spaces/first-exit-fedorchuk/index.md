---
name: The first-exit subspace of Fedorchuk’s compactum
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Independence.ThinFedorchuk.Space required_pos_diamond
  module: TopologyByExample.Spaces.Independence.ThinFedorchuk
forms:
  subject: the first-exit subspace
---
## Definition

Assume [diamond](../../axioms/diamond.md). Choose $p$ in
[Fedorchuk’s compactum](../fedorchuk-compactum/index.md) and choose a
decreasing family $(E_\alpha)_{\alpha<\omega_1}$ of closed sets through
$p$ as in the [closed fibre theorem](../fedorchuk-compactum/results/closed-fibres.md).
For example, the initial projection fibres have the required properties.
At every stage $\alpha$ where possible, choose exactly one point
$x_\alpha$ which belongs to every earlier $E_\beta$ but not to
$E_\alpha$. Take these points with the subspace topology.

## Description

The [first-exit construction](../../theorems/first-exit-subspace.md)
gives a [locally countable](locally-countable.md) and
[scattered](scattered.md) space of [cardinality $\mathfrak c$](cardinality-c.md).
It is [perfectly normal](perfectly-normal.md) and contains
[no nontrivial convergent sequences](has-nontrivial-convergent-sequence.md).
It is separable since it lies in a
[hereditarily separable space](../fedorchuk-compactum/hereditarily-separable.md).

The [sizes of its closed sets](results/closed-sets.md) force all its
[real images to be countable](functionally-countable.md) and obstruct
both the [$\Delta$ property](delta-set-space.md) and
[Dieudonné completeness](dieudonne-complete.md).

If [CH](../../axioms/ch.md) fails, a
[completely normal](../../properties/completely-normal.md)
[weakly Lindelöf](../../properties/weakly-lindelof.md) space with
[countable networks locally](../../properties/locally-countable-network.md)
and no injective convergent sequence must have size less than
$\mathfrak c$. Indeed, such a space is
[locally countable](../../theorems/local-network-no-sequence-locally-countable.md)
and hence [separable](../../theorems/weakly-lindelof-locally-countable-implies-separable.md).
Apply the [strict cardinal bound](../../theorems/not-ch-locally-countable-separable-completely-normal-cardinality.md).
