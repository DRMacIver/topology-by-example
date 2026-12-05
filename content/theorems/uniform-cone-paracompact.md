---
name: Uniform-height cones and paracompactness
kind: transfer
operator: uniform-cone
rule: iff-all
property: paracompact
status: lean
lean: TopologyByExample.UniformCone.paracompactSpace_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [paracompact](../properties/paracompact.md) if and only if $X$ is paracompact.

## Proof

*If $X$ is paracompact.* Let $\mathcal{U}$ be an open cover of $C_u(X)$, and pick $U_0 \in \mathcal{U}$ containing the apex $v$. Choose $\varepsilon > 0$ such that the open strip $W_0 = \{z \in C_u(X) : h(z) < \varepsilon\}$ lies in $U_0$, and set $\delta = \varepsilon / 2$. The closed slab $S = \{z \in C_u(X) : h(z) \ge \delta\}$ is homeomorphic to $X \times [\delta, 1]$. Since $[\delta, 1]$ is compact, [the product of a paracompact space and a compact space is paracompact](product-paracompact-compact.md), so $S$ is paracompact.

Let $\mathcal{V}_S$ be a locally finite cover of $S$ by open subsets of $S$ refining $\{U \cap S : U \in \mathcal{U}\}$, and let $O = \{z \in C_u(X) : h(z) > \delta\}$. Define
$$\mathcal{W} = \{W_0\} \cup \{V \cap O : V \in \mathcal{V}_S\}.$$
Because $O \subseteq S$ is open in $C_u(X)$ and each $V \in \mathcal{V}_S$ is the trace on $S$ of an open subset of $C_u(X)$, every set $V \cap O$ is open in $C_u(X)$. Every point $z$ with $h(z) < \varepsilon$ lies in $W_0$, and every point $z$ with $h(z) \ge \varepsilon$ satisfies $h(z) > \delta$ and therefore lies in $V \cap O$ for some $V \in \mathcal{V}_S$; hence $\mathcal{W}$ covers $C_u(X)$ and refines $\mathcal{U}$.

We verify that $\mathcal{W}$ is locally finite at each $z \in C_u(X)$. If $h(z) < \delta$, the open neighbourhood $\{w : h(w) < \delta\}$ of $z$ misses $O$ and therefore meets at most $W_0$. If $h(z) \ge \delta$, then $z \in S$, so $z$ has a neighbourhood $N$ in $C_u(X)$ whose trace $N \cap S$ meets only finitely many $V \in \mathcal{V}_S$; because $V \cap O \subseteq S$, the neighbourhood $N$ meets only the corresponding finitely many sets $V \cap O$ and possibly $W_0$.

*If $C_u(X)$ is paracompact.* The copy $X \times \{1\}$ at height $1$ is a closed subspace of $C_u(X)$ homeomorphic to $X$. Since [closed subspaces of paracompact spaces are paracompact](closed-subspace-paracompact.md), $X$ is paracompact. $\blacksquare$
