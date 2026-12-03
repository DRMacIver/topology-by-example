---
name: Compact subsets are countable
status: lean
lean: TopologyByExample.GenericLuzinSpace.compact_countable
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md), every compact subset of $H$ is countable.

## Proof

Suppose $K \subseteq H$ is compact and uncountable. Since $K$ is compact in the Hausdorff space $\mathbb{R}$, it is closed in $\mathbb{R}$, hence completely metrizable and second countable. Removing the countable set $\mathbb{Q}$ leaves an uncountable set $B = K \setminus \mathbb{Q} = K \cap \bigcap_{q \in \mathbb{Q}} (\mathbb{R} \setminus \{q\})$, which is a $G_\delta$ subset of $K$ and therefore also completely metrizable and second countable.

Fix a complete metric $d$ compatible with the topology of $B$. Let $W$ be the union of all countable open subsets of $B$; by second countability, $W$ is countable, so $P = B \setminus W$ is a nonempty closed subset of $B$ in which every nonempty open subset is uncountable. Recursively construct closed balls $B_s$ in $(P, d)$ indexed by finite binary sequences $s \in \{0, 1\}^n$ such that each $B_s$ has nonempty interior in $P$ and diameter at most $2^{-n}$, and $B_{s0}$ and $B_{s1}$ are disjoint closed balls contained in the interior of $B_s$ in $P$. By completeness of $(P, d)$, each infinite binary sequence $\sigma \in \{0, 1\}^{\mathbb{N}}$ determines a unique point $g(\sigma) \in \bigcap_{n=0}^{\infty} B_{\sigma \upharpoonright n}$, giving a continuous injection $g : \{0, 1\}^{\mathbb{N}} \to P \subseteq \mathbb{R} \setminus \mathbb{Q}$.

The image $C = g(\{0, 1\}^{\mathbb{N}})$ is compact and uncountable in $\mathbb{R}$, hence closed in $\mathbb{R}$. Because $C$ is disjoint from the dense set $\mathbb{Q}$, it has empty interior in $\mathbb{R}$ and is therefore nowhere dense (hence meagre) in $\mathbb{R}$. Since $C \subseteq H$ is uncountable, this contradicts the [Luzin property](construction.md). $\blacksquare$
