---
name: Copies of a connected space and the compact-open topology
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~arg2.connected
  - arg2.subsingleton
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_compact_open_homeo_group
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. If the homeomorphism group of $X$ is a [topological group in the compact-open topology](../properties/compact-open-homeo-group.md), so is that of $D \times X$.

## Proof

Each slice $\{d\} \times X$ is connected, and it is open because $D$ is discrete. A homeomorphism $h$ of $D \times X$ maps a slice onto a connected set, which lies in a single slice; so there are a permutation $\sigma$ of $D$ and homeomorphisms $h_d$ of $X$ with $h(d, x) = (\sigma(d), h_d(x))$, and $h$ is determined by $\sigma$ and the family $(h_d)$. Conversely every permutation of $D$, acting on the first coordinate, and every family of homeomorphisms of $X$, acting slice by slice, is a homeomorphism of $D \times X$. For points $d, e$ of $D$ the set of $h$ with $\sigma(d) = e$ is open, being the set of $h$ that map the compact set $\{(d, x_0)\}$ into the open set $\{e\} \times X$; and $h \mapsto h_d$ is continuous into the compact-open topology of $X$, because $h_d(K) \subseteq U$ says that $h$ maps $\{d\} \times K$ into $D \times U$. A compact set $K \subseteq D \times X$ meets only finitely many slices, and its trace $K_d$ on each slice is compact. Now let $f, g$ be homeomorphisms with $gf(K) \subseteq U$. For each of the finitely many $d$ with $K_d \neq \emptyset$ put $a = \sigma_f(d)$ and $e = \sigma_g(a)$; the homeomorphisms $f', g'$ with $\sigma_{f'}(d) = a$, $\sigma_{g'}(a) = e$ and $g'_a f'_d(K_d) \subseteq U_e$, where $U_e = \{y : (e, y) \in U\}$, form a neighbourhood of $(f, g)$, by continuity of composition in the homeomorphism group of $X$. The intersection of these finitely many neighbourhoods consists of pairs with $g'f'(K) \subseteq U$. Inversion is handled in the same way, using $h^{-1}(d, x) = (\sigma^{-1}(d), h_{\sigma^{-1}(d)}^{-1}(x))$ and continuity of inversion in the homeomorphism group of $X$. $\blacksquare$
