---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_secondCategory
---
## Proof

For each $(m, k) \in \mathbb{Z} \times \mathbb{Z}$, the principal lower set $\downarrow (m, k)$ is closed in $X$. Its interior is empty because any nonempty open set $U$ containing $(n, r)$ contains $(N, R)$ for $N = \max(m, n) + 1$ and $R$ sufficiently large, which cannot lie in $\downarrow (m, k)$ since $N > m$. For every $(n, r) \in X$, choosing $k \in \mathbb{Z}$ with $r \le k$ gives $(n, r) \in \downarrow (n, k)$. Hence $X = \bigcup_{(m, k) \in \mathbb{Z} \times \mathbb{Z}} \downarrow (m, k)$ is a countable union of nowhere dense closed sets, so $X$ is meagre. $\blacksquare$
