---
name: Countable power of the real line
aliases: ['$\mathbb{R}^{\mathbb{N}}$', '$\mathbb{R}^\omega$', space of real sequences, Fréchet space of real sequences]
cross_ids:
  steen-seebach: [36, 37, 108]
  pi-base: S000030
construction:
  operator: countable-power
  args: [real-line]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → ℝ"
  module: TopologyByExample.Spaces.RealPower
references:
  - {source: encyclopedia-general-topology, locator: "Article k-11, p. 497", note: "Anderson's theorem and the Kadec–Anderson theorem"}
forms:
  subject: the countable power of the real line
---
## Definition

The space $\mathbb{R}^{\mathbb{N}}$ is the
[countable power](../../operators/countable-power.md) of the
[real line](../real-line/index.md): the set of all real sequences
$(x_n)_{n \in \mathbb{N}}$, with the product topology, the topology of
coordinatewise convergence. A base is given by the sets
$\{x : |x_k - y_k| < \varepsilon \text{ for } k < n\}$ for real sequences $y$,
$n \in \mathbb{N}$ and $\varepsilon > 0$.

## Description

The space is [completely metrizable](../../theorems/countable-power-completely-metrizable.md)
and [separable](../../theorems/countable-power-separable.md), and
[every separable metrizable space embeds in it](results/separable-metrizable-embeds.md),
as in the [Hilbert cube](../hilbert-cube/index.md), which is a closed subspace.
Like the line it is [path connected](../../theorems/countable-power-path-connected.md)
and [locally path connected](../../theorems/countable-power-locally-path-connected.md).

Unlike the line it is [not weakly locally compact](../../theorems/countable-power-weakly-locally-compact.md):
a countable power is weakly locally compact only when the space is compact, and
the line is not. Every neighbourhood of a point leaves all but finitely many
coordinates free, so it contains a whole line in some coordinate direction. It is
also [not σ-compact](../../theorems/countable-power-sigma-compact.md). So a
completely metrizable, separable, path connected space need not be weakly
locally compact.

Two classical theorems of infinite-dimensional topology, cited here without
proof, identify this space with familiar spaces of analysis. Anderson's theorem
states that the Hilbert space $\ell^2$ of square-summable real sequences, with its
norm topology, is homeomorphic to $\mathbb{R}^{\mathbb{N}}$. The Kadec–Anderson
theorem extends this to every separable infinite-dimensional Fréchet space, in
particular every separable infinite-dimensional Banach space, such as the space
$C[0, 1]$ of continuous real functions on $[0, 1]$ with the supremum norm. So
these spaces have exactly the topological properties of $\mathbb{R}^{\mathbb{N}}$.
