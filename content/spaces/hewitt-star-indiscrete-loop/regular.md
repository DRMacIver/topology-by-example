---
value: true
status: lean
lean: TopologyByExample.HewittStarIndiscreteLoop.regularSpace
---
We first show that $H$ is regular, and then pull regularity back along $p : X \to H$.

*Step 1: $H$ is regular.* Both the [circle](../circle/index.md) $S^1$ and the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md) $T$ are regular Hausdorff spaces. Let $x \in H$ and let $U \subseteq H$ be an open neighbourhood of $x$. We construct an open neighbourhood $V$ of $x$ and a closed set $K$ with $V \subseteq K \subseteq U$.

Starting from an initial pair $(V_0, K_0)$ with $x \in V_0 \subseteq K_0 \subseteq U$ (either $\iota(W_0) \subseteq \iota(F_0)$ where $W_0 \subseteq F_0 \subseteq \iota^{-1}(U)$ are open and closed in $S^1$ if $x \in \iota(S^1)$, or $c_{i_0}(W_0) \subseteq c_{i_0}(F_0)$ inside $c_{i_0}(T \setminus \{a^-, a^+\})$ if $x$ is an ordinary point of copy $i_0$), build increasing sequences $V_0 \subseteq V_1 \subseteq \dots$ and $K_0 \subseteq K_1 \subseteq \dots$ inside $U$ by inducting on $n \ge 0$: for each $i \in J$ and each end $e \in \{a^-, a^+\}$ whose image $c_i(e)$ lies in $V_n$, regularity of $T$ yields an open neighbourhood $O_{i,e}$ and closed neighbourhood $C_{i,e}$ of $e$ in $T$ with $O_{i,e} \subseteq C_{i,e} \subseteq c_i^{-1}(U)$ avoiding the opposite end (and avoiding $K_0$ if $i = i_0$), which we adjoin to $V_{n+1}$ and $K_{n+1}$ respectively.

Setting $V = \bigcup_{n=0}^{\infty} V_n$ and $K = \bigcup_{n=0}^{\infty} K_n$, we have $x \in V \subseteq K \subseteq U$. By construction $\iota^{-1}(V)$ is open and $\iota^{-1}(K)$ is closed in $S^1$, and for each $i \in J$ the preimage $c_i^{-1}(V)$ is a union of open sets in $T$ while $c_i^{-1}(K)$ is a finite union of closed sets in $T$ (at most the initial set $F_0$ together with the closed neighbourhoods $C_{i,a^-}, C_{i,a^+}$ and the finite set $\{a^-, a^+\}$). Hence $V$ is open, $K$ is closed, and $x \in V \subseteq \overline{V} \subseteq K \subseteq U$. Thus $H$ is regular.

*Step 2: $X$ is regular.* Let $x \in X$ and let $U \subseteq X$ be an open neighbourhood of $x$. By definition of the initial topology, $U = p^{-1}(W)$ for an open set $W \subseteq H$ containing $p(x)$. By regularity of $H$, there is an open neighbourhood $V \subseteq H$ of $p(x)$ whose closure $\overline{V}^H$ lies in $W$. Then $p^{-1}(V)$ is an open neighbourhood of $x$ in $X$, and since $p$ is continuous,
$$\overline{p^{-1}(V)} \subseteq p^{-1}(\overline{V}^H) \subseteq p^{-1}(W) = U.$$
Therefore $X$ is regular. $\blacksquare$
