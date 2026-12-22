---
value: false
status: lean
lean: TopologyByExample.OpcHewittTelophase.not_injectivelyPathConnectedSpace
---
## Proof

Suppose for contradiction that $\gamma : [0, 1] \to X$ is an injective continuous path from $\iota(0_0)$ to $\iota(0_1)$. Let $W_0, W_1 \subseteq Y$ be the grown half-open neighbourhoods of $\iota(0_0)$ and $\iota(0_1)$ in $Y$ built from the subsets of points in the telophase space of coordinate $< 1/2$ excluding the opposite origin. Since $Y$ is open in $X$, both $W_0$ and $W_1$ are open neighbourhoods in $X$ of $\iota(0_0)$ and $\iota(0_1)$ respectively (and exclude $\infty$).

By continuity of $\gamma$ at $0$ and $1$, there exist $0 < t_1 < t_2 < 1$ such that $\gamma([0, t_1]) \subseteq W_0$ and $\gamma([t_2, 1]) \subseteq W_1$. Because no corkscrew is attached to either origin, the points $\gamma(t_1) \in W_0 \setminus \{\iota(0_0)\}$ and $\gamma(t_2) \in W_1 \setminus \{\iota(0_1)\}$ grow from positive telophase points $p_1, p_2$ with positive coordinates $\pi(p_1), \pi(p_2) \in (0, 1/2)$. Put $s = \min(\pi(p_1), \pi(p_2)) / 2 \in (0, 1/2)$.

Inside $W_0$, removing the point $\iota(s)$ disconnects the points grown from coordinates $< s$ from those grown from coordinates $> s$ together with the corkscrew tails rooted at $\iota(s)$. Since $\gamma([0, t_1]) \subseteq W_0$, connectedness of $[0, t_1]$ yields $a_1 \in (0, t_1)$ with $\gamma(a_1) = \iota(s)$. Symmetrically, connectedness of $[t_2, 1]$ inside $W_1$ yields $a_2 \in (t_2, 1)$ with $\gamma(a_2) = \iota(s)$. As $a_1 < t_1 < t_2 < a_2$, this contradicts injectivity of $\gamma$. Hence $X$ is not injectively path connected. $\blacksquare$
