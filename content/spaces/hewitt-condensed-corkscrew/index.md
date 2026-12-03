---
name: Hewitt's condensed corkscrew
cross_ids:
  steen-seebach: [92]
  pi-base: S000090
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HewittCondensedCorkscrew.Space
  module: TopologyByExample.Spaces.HewittCondensedCorkscrew
forms:
  subject: Hewitt's condensed corkscrew
references:
  - {source: steen-seebach-2e, locator: 'Example 92, pp. 111–113'}
  - {source: pi-base, locator: S000090}
---
## Definition

Let $T$ be the [Tychonoff corkscrew](../tychonoff-corkscrew/index.md), constructed from copies $P_n$ ($n \in \mathbb{Z}$) of the [deleted Tychonoff plank](../deleted-tychonoff-plank/index.md) glued along alternating top and right edges together with two additional points $a^-$ and $a^+$. Call $a^-$ and $a^+$ the *ends* (or *ideal points*) of $T$, and call the remaining points of $T$ its *ordinary points*.

Take a copy $T_i$ of $T$ for each countable ordinal $i < \omega_1$, and let $X$ be the disjoint union of the sets of ordinary points of all copies $T_i$. Both $X$ and $X \times X$ have [cardinality $\aleph_1$](results/cardinality.md), so we may fix a bijection $\Gamma : X \times X \to \omega_1$.

To connect every ordered pair of points in $X$ by a copy of the corkscrew, define for each $i < \omega_1$ a map $q_i : T_i \to X$ that maps each ordinary point of $T_i$ to itself in $X$ and sends the two ends to the pair $(x, y) = \Gamma^{-1}(i)$ by setting $q_i(a^+) = x$ and $q_i(a^-) = y$; call $x$ and $y$ the *attached points* of $T_i$. Give $X$ the final topology for the family of maps $\{q_i : i < \omega_1\}$, so that a subset $U \subseteq X$ is open if and only if $q_i^{-1}(U)$ is open in $T_i$ for every $i < \omega_1$.

Equivalently, $X$ carries the [subspace topology](results/ambient-topology.md) induced from the disjoint union $\bigsqcup_{i < \omega_1} T_i$ equipped with the topology in which a subset is open if its intersection with each $T_i$ is open and it contains every end whose attached point belongs to the subset.

## Description

Hewitt's condensed corkscrew is [regular](regular.md) and [strongly connected](strongly-connected.md) (every continuous real-valued function is constant, so in particular it is connected since [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md)), yet [every path is constant](totally-path-disconnected.md). It is [not biconnected](biconnected.md), because it [splits into two strongly connected subspaces](results/connected-partition.md), each containing at least two points.

For each $n \in \mathbb{Z}$, the union $B_n$ of the $n$-th plank quadrants across all copies $T_i$ is a [closed subspace homeomorphic to their topological disjoint sum](results/bands.md). These countably many closed subspaces cover $X$ and have empty interior, showing that $X$ is [countably metacompact](countably-metacompact.md) and [meagre](second-category.md) (not of second category). Each individual plank quadrant embeds as a [closed deleted Tychonoff plank](results/closed-plank.md), so $X$ is [not first countable](first-countable.md), [not metacompact](metacompact.md), and [not countably paracompact](countably-paracompact.md).
