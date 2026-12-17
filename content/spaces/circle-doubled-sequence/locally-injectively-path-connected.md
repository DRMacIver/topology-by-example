---
value: false
status: lean
lean: TopologyByExample.CircleDoubledSequence.not_locallyInjectivelyPathConnectedSpace
---
## Proof

Consider the open right semicircle $U = \{y \in X : \operatorname{Re} \pi(y) > 0\}$, which is an open neighbourhood of $1 \in S^1$. Suppose for contradiction that $V \subseteq U$ is an open injectively path connected neighbourhood of $1$. Because $q_n \to 1$, there exists $n \in \mathbb{N}$ such that both $q_n$ and $t_n$ lie in $V$.

Let $\gamma : [0, 1] \to V$ be an injective continuous path from $q_n$ to $t_n$, and set $\phi = \operatorname{Im} \circ \pi \circ \gamma : [0, 1] \to (-1, 1)$. Then $\phi$ is continuous with $\phi(0) = \phi(1) = \operatorname{Im} q_n$. Because $\gamma$ is injective and $q_n, t_n$ are the only two points of $U$ with imaginary part $\operatorname{Im} q_n$, the function $\phi$ cannot be constant on $[0, 1]$. By the extreme value theorem, $\phi$ attains either a value $y_1 > \operatorname{Im} q_n$ or a value $y_1 < \operatorname{Im} q_n$ at some $s_0 \in (0, 1)$.

Since the set $\{\operatorname{Im} q_k : k \in \mathbb{N}\}$ is countable, there is a real number $r$ strictly between $\operatorname{Im} q_n$ and $y_1$ such that $r \ne \operatorname{Im} q_k$ for all $k \in \mathbb{N}$. By the intermediate value theorem applied to $\phi$ on $[0, s_0]$ and on $[s_0, 1]$, there exist $s_1 \in (0, s_0)$ and $s_2 \in (s_0, 1)$ with $\phi(s_1) = \phi(s_2) = r$. Because $U$ lies in the open right semicircle and $r$ is not the imaginary part of any doubled point $q_k$, there is a unique point $p \in U$ with $\operatorname{Im} \pi(p) = r$. Hence $\gamma(s_1) = p = \gamma(s_2)$, contradicting injectivity of $\gamma$. Therefore $X$ is not locally injectively path connected. $\blacksquare$
