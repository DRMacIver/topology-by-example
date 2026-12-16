---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_injectivelyPathConnectedSpace
---
## Proof

Suppose $\gamma : [0, 1] \to X$ is an injective continuous map from $[0, 1]$ into the real layered space $X$. Because the topology on $X$ is the upper-set topology of a partial order, for every $t \in (0, 1)$ the preimage $\gamma^{-1}(\uparrow \gamma(t))$ is an open neighbourhood of $t$ in $[0, 1]$, so there is a rational-endpoint open interval $(a_t, b_t) \subseteq (0, 1)$ containing $t$ such that $\gamma(t) \le \gamma(s)$ for all $s \in (a_t, b_t)$. Since $(0, 1)$ is uncountable and there are only countably many pairs of rationals $(a, b)$, there exist distinct $s, t \in (0, 1)$ with the same interval $(a_s, b_s) = (a_t, b_t)$. Then $s \in (a_t, b_t)$ and $t \in (a_s, b_s)$, so $\gamma(t) \le \gamma(s) \le \gamma(t)$, whence $\gamma(s) = \gamma(t)$ by antisymmetry, contradicting injectivity. Therefore $X$ is not injectively path connected. $\blacksquare$
