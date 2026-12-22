---
value: true
status: lean
lean: TopologyByExample.HewittTelophase.locallyInjectivelyPathConnectedSpace
---
We first show that $X$ is locally path connected, and then prove that removing either origin leaves an open Hausdorff subspace of $X$.

*Step 1: $X$ is locally path connected.* Every point of $B$ has a neighbourhood basis of path-connected open sets: at $0_b$ ($b \in \{0, 1\}$), the sets $\{0_b\} \cup (0, r)$ ($0 < r \le 1$) are open and path connected (joining $0_b$ to $t \in (0, r)$ along $s \mapsto st$); at $t \in (0, 1]$, the open intervals $(t - \varepsilon, t + \varepsilon) \cap (0, 1]$ are convex and path connected. Hence $B$ is locally path connected.

Given any open set $U \subseteq X$ and $x \in U$, let $C$ be the path component of $x$ in $U$. Then $\iota^{-1}(C)$ is open in $B$: for each $p \in \iota^{-1}(C)$, local path connectedness of $B$ yields an open path-connected neighbourhood $V \subseteq \iota^{-1}(U)$ of $p$, and $\iota(V)$ is path connected inside $U$ meeting $C$ at $\iota(p)$, so $V \subseteq \iota^{-1}(C)$. Similarly, because the Bernstein–Niemytzki corkscrew $T$ is [locally path connected](../bernstein-niemytzki-corkscrew/locally-path-connected.md), for every $i \in J$ the preimage $c_i^{-1}(C)$ is open in $T$. By definition of the final topology, $C$ is open in $X$. Thus $X$ is locally path connected.

*Step 2: For each $b \in \{0, 1\}$, the open subspace $O_b = X \setminus \{\iota(0_{1-b})\}$ is Hausdorff.* Since $X$ is [T₁](t1.md), $O_b$ is open in $X$. Let $x, y \in O_b$ be distinct. Call a pair of disjoint open subsets $(U, V)$ of $X$ *grown* from initial disjoint open sets $(U_0, V_0)$ in $B$ (or in a single corkscrew $c_{i_0}(T \setminus \{a^-, a^+\})$) by inductively adjoining, at each stage $n \ge 0$ and for each $i \in J$:

- if $x_i$ and $\iota(z_0)$ both lie in $U_n$ (or both in $V_n$), all of $c_i(T)$ to $U_{n+1}$ (or $V_{n+1}$);
- if one of $x_i, \iota(z_0)$ lies in $U_n$ and the other in $V_n$, disjoint open neighbourhoods in $T$ of $a^+$ and $a^-$ (which exist because $T$ is Hausdorff) to $U_{n+1}$ and $V_{n+1}$;
- if only one of $x_i, \iota(z_0)$ lies in $U_n \cup V_n$, an open neighbourhood in $T$ of the corresponding end avoiding the other end.

Taking unions over all $n$ yields disjoint open subsets of $X$ containing $U_0$ and $V_0$ respectively. To obtain the initial disjoint open sets $(U_0, V_0)$ separating $x$ and $y$:

- If $x, y \in \iota(B \setminus \{0_{1-b}\})$, then $\pi(\iota^{-1}(x)) \ne \pi(\iota^{-1}(y))$; putting $m = (\pi(\iota^{-1}(x)) + \pi(\iota^{-1}(y))) / 2$, the preimages of $[0, m)$ and $(m, 1]$ under $\pi$ are disjoint open neighbourhoods in $B$ separating $\iota^{-1}(x)$ and $\iota^{-1}(y)$, and growing them separates $x$ and $y$ in $X$.
- If $x = c_{i_0}(p)$ for an ordinary point $p \in T \setminus \{a^-, a^+\}$ and $y$ does not lie in $c_{i_0}(T \setminus \{a^-, a^+\})$, choose an open neighbourhood $N_p$ of $p$ in $T \setminus \{a^-, a^+\}$; its image $c_{i_0}(N_p)$ is disjoint from $\iota(B)$ and from $c_i(T \setminus \{a^-, a^+\})$ for $i \ne i_0$, and growing $(c_{i_0}(N_p), \emptyset)$ from $p$ together with an open neighbourhood of $y$ (choosing disjoint open neighbourhoods of $a^-, a^+$ and $p$ in the Hausdorff space $T$ when $y$ or $x_{i_0}$ is an end) separates $x$ and $y$.
- If $x = c_{i_0}(p)$ and $y = c_{i_0}(q)$ for distinct ordinary points $p, q \in T \setminus \{a^-, a^+\}$, choose disjoint open neighbourhoods of $p$ and $q$ in $T \setminus \{a^-, a^+\}$ and grow them symmetrically.

In every case $x$ and $y$ have disjoint open neighbourhoods in $X$, hence in $O_b$. Thus $O_b$ is Hausdorff.

*Step 3: $X$ is locally injectively path connected.* Each $O_b$ is an open subspace of the locally path connected space $X$, hence is locally path connected. Being Hausdorff and locally path connected, each $O_b$ is locally injectively path connected because [Hausdorff locally path-connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md). Since $X = O_0 \cup O_1$, every point $x \in X$ lies in some $O_b$, so every open neighbourhood $U$ of $x$ in $X$ contains an open injectively path connected neighbourhood of $x$ in $O_b$ (which is open in $X$ as $O_b$ is open). Therefore $X$ is locally injectively path connected. $\blacksquare$
