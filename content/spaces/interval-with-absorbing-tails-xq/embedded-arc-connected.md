---
value: false
status: lean
lean: TopologyByExample.IntervalAbsorbingTails.not_embeddedArcConnected
---
For any $n \in \mathbb{N}$, set $a_n = \frac{9}{10} p_n$ and $b_n = \frac{21}{10} p_n$. We show that no embedding $\gamma : I \to [-1, 1]$ joins $a_n$ to $b_n$; taking $n = 0$ shows that the space is not connected by embedded arcs.

The sets $L = [-1, m_n)$ and $R = (m_n, 1]$ are disjoint open sets containing $a_n$ and $b_n$ respectively. Since $\gamma(I)$ is connected, $m_n = \gamma(t_0)$ for some $t_0 \in (0, 1)$. Set $C_1 = \gamma([0, t_0))$. Then $C_1$ is connected, contains $a_n$, omits $m_n$ (by injectivity of $\gamma$), and hence $C_1 \subseteq L$; moreover $m_n \in \overline{C_1}$ by continuity of $\gamma$.

*Claim 1: $p_n \in C_1$.* If $p_n \notin C_1$, then $L_0 = [-1, p_n)$ and $R_0 = (p_n, m_n)$ are disjoint open sets covering $C_1$ with $a_n \in C_1 \cap L_0$. Since $W = (p_n, 1]$ is an open neighbourhood of $m_n \in \overline{C_1}$, $W$ meets $C_1$, and as $C_1 \subseteq L$ this gives a point in $C_1 \cap R_0$, contradicting connectedness of $C_1$.

*Claim 2: $C_1$ meets $(p_n, p_n + \delta)$ for every $\delta > 0$.* Suppose $C_1$ misses $(p_n, p_n + \delta)$ for some $\delta > 0$, and set $c' = p_n + \min(\delta/2, p_n/2) \in (p_n, m_n)$. Then $c' \notin C_1$, so the disjoint open sets $[-1, c')$ and $(c', m_n)$ cover $C_1$ with $a_n \in C_1 \cap [-1, c')$. The open neighbourhood $W' = (c', 1] \cup (p_n, p_n + \delta)$ of $m_n$ meets $C_1$, and since $C_1$ misses $(p_n, p_n + \delta)$ and lies in $L$, $C_1$ meets $(c', m_n)$, contradicting connectedness of $C_1$.

By Claim 1, $p_n = \gamma(t_1)$ for some $t_1 < t_0$. Since $I$ is Hausdorff and $\gamma$ is an embedding, there exist open sets $U \ni p_n$ and $V \ni m_n$ whose preimages under $\gamma$ are disjoint. Because $U$ is Euclidean-open and $V$ is open in the space, there exist $\varepsilon, \delta > 0$ such that $(p_n, p_n + \varepsilon) \subseteq U$ and $(p_n, p_n + \delta) \subseteq V$. By Claim 2, $C_1 \subseteq \gamma(I)$ meets $(p_n, p_n + \min(\varepsilon, \delta)) \subseteq U \cap V$, contradicting disjointness of $\gamma^{-1}(U)$ and $\gamma^{-1}(V)$. $\blacksquare$
