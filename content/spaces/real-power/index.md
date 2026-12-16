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
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "ℕ → ℝ"
  module: TopologyByExample.Spaces.RealAndMetric.Bundle03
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
as it does in the [Hilbert cube](../hilbert-cube/index.md) $I^{\mathbb{N}}$. The
Hilbert cube is the subspace of sequences with every term in $I = [0, 1]$, which
is closed, as the intersection of the closed sets $\{x : 0 \le x_n \le 1\}$.
Like the line, $\mathbb{R}^{\mathbb{N}}$ is
[path connected](../../theorems/countable-power-path-connected.md) and
[locally path connected](../../theorems/countable-power-locally-path-connected.md).

Unlike the line it is not weakly locally compact, since
[a countable power is weakly locally compact only when the space is compact](../../theorems/countable-power-weakly-locally-compact.md),
and the line is not. Concretely, every neighbourhood of a point $x$ contains a
basic open set that restricts only the coordinates of index less than some $n$,
and so contains the line $\{x + t e_n : t \in \mathbb{R}\}$, where $e_n$ is the
sequence with $1$ in place $n$ and $0$ elsewhere. This line is closed and
homeomorphic to $\mathbb{R}$, so no neighbourhood of $x$ is compact. It is also
[not σ-compact](../../theorems/countable-power-sigma-compact.md), again because the
line is not compact. So a
completely metrizable, separable, path connected space need not be weakly
locally compact.

By a theorem of Anderson, the Hilbert space $\ell^2$ of square-summable real
sequences, with its norm topology, is homeomorphic to $\mathbb{R}^{\mathbb{N}}$.
By the Kadec–Anderson theorem, every separable infinite-dimensional Fréchet space
(a locally convex topological vector space whose topology is given by a complete
translation-invariant metric) is homeomorphic to $\mathbb{R}^{\mathbb{N}}$ as
well; in particular so is every separable infinite-dimensional Banach space, such
as the space $C[0, 1]$ of continuous real functions on $[0, 1]$ with the supremum
norm. A homeomorphism preserves every topological property, so these spaces have
exactly the topological properties of $\mathbb{R}^{\mathbb{N}}$.
