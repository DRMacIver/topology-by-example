---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_frechetUrysohnSpace
---
## Proof

Consider the sequence $s_n = 1 - 1/(n + 2) \in (0, 1)$ converging to the anchor point $1$ in the base interval $[0, 1]$, and let $j_n$ be the corkscrew index whose positive pole is attached to $s_n$. Set $y_{n, m} = \mathrm{of}(\mathrm{cork}(j_n, m + 1, p_2))$ where $p_2 = (0, 2)$ in the Niemytzki plane, and let $A = \{y_{n, m} : n, m \in \mathbb{N}\}$. Every open neighbourhood of the anchor point in $Y$ is $\pi^{-1}(V)$ for an open $V \ni 1$ in $B$; then $s_n \in V$ for large $n$, hence $V$ contains a positive tail of copy $j_n$, hence $y_{n, m} \in \pi^{-1}(V)$ for large $m$. Thus the anchor point lies in $\overline{A}$. Suppose a sequence $(u_k)$ in $A$ converges to the anchor point, with $u_k = y_{n_k, m_k}$. If $(n_k)$ is bounded by $N$, then all $\pi(u_k)$ lie in the closed finite union $\bigcup_{j \le N} \mathrm{copy}_{j_j}(T) \subseteq B$, where $T = \{+\infty\} \cup \{\mathrm{chart}(m + 1, p_2) : m \in \mathbb{N}\}$, which misses $1$, a contradiction. If $(n_k)$ is unbounded, pass to a subsequence with strictly increasing $n_{\varphi(k)}$; its projection meets each corkscrew copy in at most one point and misses the base interval, so it is closed in $B$ and misses $1$, again a contradiction. Therefore $Y$ is not Fréchet–Urysohn. $\blacksquare$
