---
value: false
status: lean
lean: TopologyByExample.MainClosures.compactDispersionCantor_not_sigmaLocallyFiniteBase
---
## Proof

Suppose $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ is a $\sigma$-locally finite basis. For each $x \in C$, let $y_1 = (1, 0, 0, \dots)$ and $y_2 = (0, 1, 1, \dots)$; since $q(x, y_1)$ has an open neighbourhood omitting $q(x, y_2)$, some $B_x \in \mathcal{B}_{n(x)}$ contains $q(x, y_1)$ and omits $q(x, y_2)$. By the pigeonhole principle, uncountably many $x \in C$ share the same $n$. Taking a condensation point $x^*$ of this uncountable set in $C$, every neighbourhood of $q(x^*, y_2)$ meets infinitely many distinct $B_x \in \mathcal{B}_n$, contradicting local finiteness of $\mathcal{B}_n$. $\blacksquare$
