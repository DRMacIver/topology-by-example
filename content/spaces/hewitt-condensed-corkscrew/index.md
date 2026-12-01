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

Let $T$ be the [Tychonoff corkscrew](../tychonoff-corkscrew/index.md),
with ideal points $a^-,a^+$. Take a copy $T_i$ for each $i<\omega_1$.
Let $X$ be the disjoint union of their ordinary points. Both $X$ and
$X\times X$ have [cardinality $\aleph_1$](results/cardinality.md).
Fix a bijection $\Gamma:X\times X\to\omega_1$.

Define $q_i:T_i\to X$ by retaining each ordinary point of copy $i$.
If $i=\Gamma(x,y)$, send $a^+$ to $x$ and $a^-$ to $y$. Give $X$ the
final topology for all maps $q_i$. Thus $U\subseteq X$ is open exactly
when $q_i^{-1}(U)$ is open in $T_i$ for every $i$. This also gives the
[ambient subspace description](results/ambient-topology.md).

## Description

Every [continuous real function is constant](strongly-connected.md),
and [every path is constant](totally-path-disconnected.md). The space
itself is connected and even [splits into two nondegenerate strongly
connected subspaces](results/connected-partition.md). Its
[closed plank bands](results/bands.md) exhibit it as
[countably metacompact](countably-metacompact.md) and
[meagre](second-category.md).
