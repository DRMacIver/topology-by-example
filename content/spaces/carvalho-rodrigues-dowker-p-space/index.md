---
name: Carvalho–Rodrigues Dowker P-space
aliases: [Dowker P-space of cardinality ℵ₂]
construction: base
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace
  module: TopologyByExample.Spaces.CarvalhoRodriguesDowker
forms:
  subject: the Carvalho–Rodrigues Dowker P-space
references:
- {source: carvalho-rodrigues-2026-dowker-aleph2, locator: "Section 6, Theorem D"}
---
## Definition

Let $E \subseteq \omega_2$ be the stationary set of ordinals below $\omega_2$ of cofinality $\omega_1$. Fix a $C$-sequence on $\omega_2$ avoiding $E$ (or, equivalently, for each $\eta < \omega_2$ an injection from $\eta$ into $\omega_1$ whose record points give the step function of a minimal walk), and let $\rho_2(\xi, \eta) \in \mathbb{N}$ be the number of steps in the minimal walk from $\eta$ down to $\xi$.

Equip $\omega_2 \times \mathbb{Z}$ with the *walk topology*: a subset $U \subseteq \omega_2 \times \mathbb{Z}$ is open if for every $(\delta, j) \in U$ with $\delta \in E$ there exists $\gamma < \delta$ such that $(\xi, j + \rho_2(\xi, \delta)) \in U$ whenever $\gamma < \xi < \delta$. Every point $(\alpha, j)$ with $\alpha \notin E$ is isolated, and at each $(\delta, j)$ with $\delta \in E$ the sets
$$G(\delta, j, \gamma) = \{(\delta, j)\} \cup \{(\xi, j + \rho_2(\xi, \delta)) : \gamma < \xi < \delta\}$$
for $\gamma < \delta$ form a local base of clopen neighbourhoods.

Call a subset $A \subseteq \omega_2 \times \mathbb{Z}$ *big* if its first projection is unbounded in $\omega_2$. Let $X \subseteq \omega_2 \times \mathbb{Z}$ be a big closed subspace containing no two disjoint big closed subsets, equipped with the subspace topology.

## Description

The Carvalho–Rodrigues Dowker P-space is a [normal](normal.md) [$T_1$](t1.md) space that is not [countably metacompact](countably-metacompact.md), hence a Dowker space. It is a [zero-dimensional](zero-dimensional.md) [P-space](p-space.md) of [cardinality $\aleph_2$](results/cardinality.md), and in particular has [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md) without any set-theoretic assumption beyond ZFC.
