---
name: Uniform cones with lexicographic height and paracompactness
kind: transfer
operator: pathless-cone
rule: iff-all
property: paracompact
status: lean
lean: TopologyByExample.PathlessCone.paracompactSpace_iff
---
## Statement

The [uniform cone with lexicographic height](../operators/pathless-cone.md) $C_K(X)$ is [paracompact](../properties/paracompact.md) if and only if $X$ is paracompact.

## Proof

*If $X$ is paracompact.* Let $\mathcal{U}$ be an open cover of $C_K(X)$, and pick $U_0 \in \mathcal{U}$ containing the apex $v$. Choose $\varepsilon \in K$ with $\varepsilon > 0_K$ such that the open strip $W_0 = \{z \in C_K(X) : h(z) < \varepsilon\}$ lies in $U_0$, and choose $\delta \in K$ with $0_K < \delta < \varepsilon$. The closed slab $S = \{z \in C_K(X) : h(z) \ge \delta\}$ is homeomorphic to $X \times [\delta, 1_K]$. Since $[\delta, 1_K]$ is compact, [the product of a paracompact space and a compact space is paracompact](product-paracompact-compact.md), so $S$ is paracompact.

Let $\mathcal{V}_S$ be a locally finite cover of $S$ by open subsets of $S$ refining $\{U \cap S : U \in \mathcal{U}\}$, and let $O = \{z \in C_K(X) : h(z) > \delta\}$. Define
$$\mathcal{W} = \{W_0\} \cup \{V \cap O : V \in \mathcal{V}_S\}.$$
Because $O \subseteq S$ is open in $C_K(X)$ and each $V \in \mathcal{V}_S$ is the trace on $S$ of an open subset of $C_K(X)$, every set $V \cap O$ is open in $C_K(X)$. Every point $z$ with $h(z) < \varepsilon$ lies in $W_0$, and every point $z$ with $h(z) \ge \varepsilon$ satisfies $h(z) > \delta$ and therefore lies in $V \cap O$ for some $V \in \mathcal{V}_S$; hence $\mathcal{W}$ covers $C_K(X)$ and refines $\mathcal{U}$.

We verify that $\mathcal{W}$ is locally finite at each $z \in C_K(X)$. If $h(z) < \delta$, the open neighbourhood $\{w : h(w) < \delta\}$ of $z$ misses $O$ and therefore meets at most $W_0$. If $h(z) \ge \delta$, then $z \in S$, so $z$ has a neighbourhood $N$ in $C_K(X)$ whose trace $N \cap S$ meets only finitely many $V \in \mathcal{V}_S$; because $V \cap O \subseteq S$, the neighbourhood $N$ meets only the corresponding finitely many sets $V \cap O$ and possibly $W_0$.

*If $C_K(X)$ is paracompact.* The copy $X \times \{1_K\}$ at top height is a closed subspace of $C_K(X)$ homeomorphic to $X$. Since [closed subspaces of paracompact spaces are paracompact](closed-subspace-paracompact.md), $X$ is paracompact. $\blacksquare$
