---
value: false
status: lean
lean: TopologyByExample.SpecialLuzinSpace.not_isCompletelyMetrizableSpace
lean_proof: TopologyByExample.SpecialLuzinSpace.not_isCompletelyMetrizableSpace required_pos_ch
---
Suppose $L$ admits a compatible complete metric $d$. Let $W$ be the union of all countable open subsets of $L$. Since $L$ is [second countable](second-countable.md), it has a countable base, and $W$ equals the union of the countable basic open sets; hence $W$ is countable. Because $L$ is [uncountable](results/construction.md), the closed set $P = L \setminus W$ is nonempty. Moreover, $P$ has no isolated points: if an open set $U \subseteq L$ met $P$ in a single point $x$, then $U \subseteq W \cup \{x\}$ would be countable and open, forcing $x \in W$, a contradiction.

Since $P$ is a nonempty closed set without isolated points, recursively construct a family of open balls $B_s$ in $(L, d)$ indexed by finite binary strings $s \in \{0, 1\}^n$ ($n \in \mathbb{N}$) such that each $B_s$ meets $P$ and has diameter at most $2^{-n}$, the closures $\overline{B_{s0}}$ and $\overline{B_{s1}}$ are disjoint and contained in $B_s$. (At each step, $B_s \cap P$ contains at least two distinct points because $P$ has no isolated points, so sufficiently small disjoint closed balls around them inside $B_s$ supply $B_{s0}$ and $B_{s1}$.)

For each infinite binary sequence $\sigma \in \{0, 1\}^{\mathbb{N}}$, the nested closed subsets $\overline{B_{\sigma \upharpoonright n}} \cap P$ of the complete metric space $(P, d)$ are nonempty with diameters tending to $0$, so their intersection consists of a unique point $\varphi(\sigma) \in P$. The map $\varphi : \{0, 1\}^{\mathbb{N}} \to L$ is continuous and injective, so its image is an uncountable compact subset of $L$. However, [every compact subset of $L$ is countable](sigma-compact.md), a contradiction. $\blacksquare$
