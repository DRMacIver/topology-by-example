---
value: false
status: lean
lean: TopologyByExample.GenericLuzinSpace.not_isCompletelyMetrizableSpace
lean_proof: TopologyByExample.GenericLuzinSpace.not_isCompletelyMetrizableSpace required_pos_ch
---
Suppose $H$ admitted a complete metric $d$ compatible with its topology. Let $W$ be the union of all countable open subsets of $H$. Since $H$ is [second countable](second-countable.md), $W$ is a countable union of countable sets and hence countable. Because $H$ is [uncountable](results/construction.md), the complement $P = H \setminus W$ is a nonempty closed subset of $H$ in which every nonempty open subset is uncountable, and in particular contains at least two distinct points.

Recursively construct closed balls $B_s$ in $(P, d)$ indexed by finite binary sequences $s \in \{0, 1\}^n$ such that each $B_s$ has nonempty interior in $P$ and diameter at most $2^{-n}$, and $B_{s0}$ and $B_{s1}$ are disjoint closed balls contained in the interior of $B_s$ in $P$ (given $B_s$, choose two distinct points in its interior in $P$ and take small enough closed balls around them). Because $P$ is closed in the complete metric space $(H, d)$, $(P, d)$ is complete, so each infinite binary sequence $\sigma \in \{0, 1\}^{\mathbb{N}}$ determines a unique point $g(\sigma) \in \bigcap_{n=0}^{\infty} B_{\sigma \upharpoonright n}$. The resulting map $g : \{0, 1\}^{\mathbb{N}} \to P \subseteq H$ is continuous and injective. Since $\{0, 1\}^{\mathbb{N}}$ is compact and uncountable, its image $g(\{0, 1\}^{\mathbb{N}})$ is an uncountable compact subset of $H$, contradicting that [every compact subset of $H$ is countable](results/compact-subsets.md). $\blacksquare$
