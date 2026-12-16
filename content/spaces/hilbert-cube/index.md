---
name: Hilbert cube
aliases: ['$I^{\mathbb{N}}$', '$[0, 1]^\omega$', countable power of the unit interval]
cross_ids:
  steen-seebach: [38]
  pi-base: S000032
construction:
  operator: countable-power
  args: [unit-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → unitInterval"
  module: TopologyByExample.Spaces.General.Bundle02
forms:
  subject: the Hilbert cube
---
## Definition

The **Hilbert cube** $Q = I^{\mathbb{N}}$ is the
[countable power](../../operators/countable-power.md) of the
[unit interval](../unit-interval/index.md) $I = [0, 1]$: the set of all sequences
$(x_n)_{n \in \mathbb{N}}$ with every $x_n \in I$, with the product topology. A
base is given by the sets $\{x \in Q : |x_k - y_k| < \varepsilon \text{ for } k < n\}$
for $y \in Q$, $n \in \mathbb{N}$ and $\varepsilon > 0$.

## Description

The Hilbert cube is the universal separable metrizable space:
[every separable metrizable space embeds in $Q$](results/separable-metrizable-embeds.md).
Conversely every subspace of $Q$ is separable and metrizable, since $Q$ is
[second countable](../../theorems/countable-power-second-countable.md) and
[metrizable](../../theorems/countable-power-metrizable.md), both properties pass
to subspaces ([second countability](../../theorems/subspace-second-countable.md),
[metrizability](../../theorems/subspace-metrizable.md)), and
[second countable spaces are separable](../../theorems/second-countable-implies-separable.md).
So the separable metrizable spaces are, up to homeomorphism,
exactly the subspaces of $Q$. Since $Q$ is
[compact](../../theorems/countable-power-compact.md) and Hausdorff, its closed
subspaces are exactly its compact subspaces, and these are, up to homeomorphism,
exactly the compact metrizable spaces: a compact metrizable space is
[σ-compact](../../theorems/compact-implies-sigma-compact.md), hence
[Lindelöf](../../theorems/sigma-compact-implies-lindelof.md), hence
[separable](../../theorems/lindelof-metrizable-implies-separable.md), so it embeds in
$Q$, with compact image.

It is the infinite-dimensional analogue of the cube $I^n$ and shares its
connectedness: it is [path connected](../../theorems/countable-power-path-connected.md)
and [locally path connected](../../theorems/countable-power-locally-path-connected.md),
because $I$ is both. The [Cantor set](../cantor-set/index.md) is
neither: since the two-point discrete space is not path connected, the Cantor set
is [not path connected](../../theorems/countable-power-path-connected.md) and
[not locally path connected](../../theorems/countable-power-locally-path-connected.md).
Yet [the Hilbert cube is a continuous image of the Cantor set](results/image-of-cantor-set.md).
