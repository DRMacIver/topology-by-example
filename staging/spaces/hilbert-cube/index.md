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
  module: TopologyByExample.Spaces.HilbertCube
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
[every separable metrizable space embeds in $Q$](results/separable-metrizable-embeds.md),
and $Q$ is itself [separable](../../theorems/countable-power-separable.md) and
[metrizable](../../theorems/countable-power-metrizable.md). So the separable
metrizable spaces are, up to homeomorphism, exactly the subspaces of $Q$, and the
compact metrizable spaces are exactly its closed subspaces, since $Q$ is
[compact](../../theorems/countable-power-compact.md) and Hausdorff.

It is the infinite-dimensional analogue of the cube $I^n$ and shares its
connectedness: it is [path connected](../../theorems/countable-power-path-connected.md)
and [locally path connected](../../theorems/countable-power-locally-path-connected.md),
because $I$ is both. In the other direction from the
[Cantor set](../cantor-set/index.md), which has none of these properties,
[the Hilbert cube is a continuous image of the Cantor set](results/image-of-cantor-set.md).
