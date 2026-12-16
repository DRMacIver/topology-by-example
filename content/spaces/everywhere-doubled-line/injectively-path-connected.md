---
value: false
status: lean
lean: TopologyByExample.EverywhereDoubledLine.not_injectivelyPathConnectedSpace
---
Suppose an arc $\gamma : I \to X$ joined $(0, 0)$ and $(0, 1)$; in particular, $\gamma$ is continuous and injective. The first-coordinate projection $\pi_1 : X \to \mathbb{R}$, $\pi_1(x, i) = x$, is continuous because $\pi_1^{-1}(U) = U \times \{0, 1\}$ is open in $X$ for every open $U \subseteq \mathbb{R}$. Hence $g = \pi_1 \circ \gamma : I \to \mathbb{R}$ is continuous, with $g(0) = g(1) = 0$.

At $t = 1/2$, we have $g(1/2) \ne 0$, since both points over $0$ are already taken as $\gamma(0)$ and $\gamma(1)$ and $\gamma$ is injective. The upper line $B = \mathbb{R} \times \{1\}$ is closed and discrete, so its intersection with the compact image $\gamma(I)$ is finite. Choose a real number $m$ strictly between $0$ and $g(1/2)$ that is not the first coordinate of any point in $\gamma(I) \cap B$. By the intermediate value theorem applied on $[0, 1/2]$ and on $[1/2, 1]$, there exist $t_1 \in (0, 1/2)$ and $t_2 \in (1/2, 1)$ such that $g(t_1) = g(t_2) = m$. By the choice of $m$, neither $\gamma(t_1)$ nor $\gamma(t_2)$ lies in $B$, so $\gamma(t_1) = (m, 0) = \gamma(t_2)$, contradicting injectivity of $\gamma$. $\blacksquare$
