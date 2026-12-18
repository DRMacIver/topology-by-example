---
value: false
status: lean
lean: TopologyByExample.SierpinskiCircle.not_locallyInjectivelyPathConnectedSpace
---
## Proof

Let $S = \{z \in S^1 : \operatorname{Re} z < 0\}$ be the open left semicircle of $S^1$, and set $W = \pi^{-1}(S)$. Because $\pi : X \to S^1$ is continuous and $\pi(d) = -1 \in S$, the set $W$ is an open neighbourhood of $d$ in $X$.

Suppose for a contradiction that $V \subseteq W$ is an injectively path connected open neighbourhood of $d$. Because $V$ is open and $d \in V$, we also have $\iota(-1) \in V$. Choose an injective continuous map $\gamma : I \to V$ with $\gamma(0) = d$ and $\gamma(1) = \iota(-1)$. Define the continuous real-valued function $f : I \to \mathbb{R}$ by
$$
f(t) = \operatorname{Im}\bigl(\pi(\gamma(t))\bigr).
$$
Then $f(0) = \operatorname{Im}(-1) = 0$ and $f(1) = \operatorname{Im}(-1) = 0$.

Consider $t = \tfrac{1}{2}$. Because $\gamma$ is injective, $\gamma(\tfrac{1}{2})$ is distinct from both $\gamma(0) = d$ and $\gamma(1) = \iota(-1)$, so $\pi(\gamma(\tfrac{1}{2})) \ne -1$. On the open left semicircle $S$, each point $z \in S$ satisfies $\operatorname{Re} z = -\sqrt{1 - (\operatorname{Im} z)^2}$, so the imaginary part uniquely determines $z$ on $S$. In particular $\pi(\gamma(\tfrac{1}{2})) \ne -1$ implies $f(\tfrac{1}{2}) \ne 0$.

Set $y = \tfrac{1}{2} f(\tfrac{1}{2}) \ne 0$. Then $y$ lies strictly between $0 = f(0) = f(1)$ and $f(\tfrac{1}{2})$. By the intermediate value theorem applied to $f$ on $[0, \tfrac{1}{2}]$ and on $[\tfrac{1}{2}, 1]$, there exist $t_1 \in (0, \tfrac{1}{2})$ and $t_2 \in (\tfrac{1}{2}, 1)$ such that $f(t_1) = y = f(t_2)$. Because both $\pi(\gamma(t_1))$ and $\pi(\gamma(t_2))$ lie in $S$ and have the same nonzero imaginary part $y$, they are equal and distinct from $-1$. Since $\pi$ is injective on $X \setminus \{d, \iota(-1)\}$, this yields $\gamma(t_1) = \gamma(t_2)$, contradicting that $\gamma$ is injective with $t_1 < \tfrac{1}{2} < t_2$. Therefore $X$ is not locally injectively path connected. $\blacksquare$
