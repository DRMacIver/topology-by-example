---
value: false
status: lean
lean: TopologyByExample.GatedSubspace.Meagre.not_sigmaCompactSpace
---
## Proof

The map $\pi_{\mathbb{N}}$ maps $X$ continuously onto $N = \{u \in [0, 1)^{\mathbb{N}} : u_0 \in \mathbb{Q} \text{ or } u_1 \in \mathbb{Q}\}$. If $N = \bigcup_{k \in \mathbb{N}} K_k$ with each $K_k$ compact, let $m_k = \sup \{u_{k+2} : u \in K_k\} < 1$ (taking $0$ if $K_k = \emptyset$); then the sequence $u$ with $u_0 = u_1 = 0$ and $u_{k+2} = \max(0, (m_k + 1)/2)$ lies in $N \setminus \bigcup_k K_k$, a contradiction. Thus neither $N$ nor $X$ is $\sigma$-compact. $\blacksquare$
