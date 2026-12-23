---
name: Copies of a connected space and the compact-open topology
kind: transfer
operator: product
clauses:
  - [~arg1.discrete, ~arg2.connected, ~arg2.compact-open-homeo-group, result.compact-open-homeo-group]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_compactOpenHomeoGroup
lean_proof: "fun _ _ _ ↦ TopologyByExample.HomeoGroups.prodDiscrete_compactOpenHomeoGroup"
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space. If the homeomorphism group of $X$ is a [topological group in the compact-open topology](../properties/compact-open-homeo-group.md), so is that of $D \times X$.

The same holds with the two factors exchanged.

## Proof

If $X$ is empty, so is the product, and there is nothing to prove. Suppose that $X\neq\varnothing$. The copies $\{d\}\times X$ are exactly the connected components, since each is connected and clopen. A homeomorphism $h$ therefore permutes them and has the form
$$
h(d,x)=(\sigma(d),h_d(x)),
$$
where $\sigma$ permutes $D$ and each $h_d$ is a homeomorphism of $X$.

Fix $x_0\in X$. For points $d, e$ of $D$ the set of $h$ with $\sigma(d) = e$ is open, being the set of $h$ that map the compact set $\{(d, x_0)\}$ into the open set $\{e\} \times X$. Moreover, $h \mapsto h_d$ is continuous into the compact-open topology of $X$, because $h_d(K) \subseteq U$ says that $h$ maps $\{d\} \times K$ into $D \times U$.

A compact set $K \subseteq D \times X$ meets only finitely many slices, and its trace $K_d$ on each slice is compact.

Let $U$ be open and $f, g$ homeomorphisms with $gf(K) \subseteq U$. For each of the finitely many $d$ with $K_d \neq \emptyset$ put $a = \sigma_f(d)$ and $e = \sigma_g(a)$. The homeomorphisms $f', g'$ with $\sigma_{f'}(d) = a$, $\sigma_{g'}(a) = e$ and $g'_a f'_d(K_d) \subseteq U_e$, where $U_e = \{y : (e, y) \in U\}$, form a neighbourhood of $(f, g)$, by continuity of composition in the homeomorphism group of $X$. The intersection of these finitely many neighbourhoods consists of pairs with $g'f'(K) \subseteq U$. For inversion, fixing $\sigma^{-1}(d)=a$ amounts to the open condition $\sigma(a)=d$. On this set use $h^{-1}(d, x) = (\sigma^{-1}(d), h_{\sigma^{-1}(d)}^{-1}(x))$ and continuity of inversion in the homeomorphism group of $X$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
