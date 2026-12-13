---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_frechetUrysohnSpace
---
## Proof

Fix a base point $x_0 = (0, 0, \mathrm{axis}(0))$ and let $i_0$ be the index of the corkscrew copy attaching $(x_0, x_0)$. For each $n \in \mathbb{N}$, let $x_n = (i_0, n + 1, b_0)$ and let $j_n$ be the index of the corkscrew copy attaching $(x_n, x_n)$; set $y_{n, m} = (j_n, m + 1, b_0)$ and $A = \{y_{n, m} : n, m \in \mathbb{N}\}$. Every open neighbourhood $U$ of $x_0$ contains a positive tail of copy $i_0$, hence contains $x_n$ for large $n$, and therefore contains a positive tail of copy $j_n$, hence contains $y_{n, m}$ for large $m$; thus $x_0 \in \overline{A}$. Suppose a sequence $(u_k)$ in $A$ converges to $x_0$, with $u_k = y_{n_k, m_k}$. If $(n_k)$ is bounded by $N$, then all $u_k$ lie in the finite union of closed sets $\bigcup_{j \le N} \mathrm{copy}_{j_j}(T)$, where $T = \{+\infty\} \cup \{\mathrm{chart}(m + 1, b_0) : m \in \mathbb{N}\}$ is closed in the corkscrew; this closed union misses $x_0$ (since $x_n \ne x_0$ and $x_0$ has layer $0$), contradicting $u_k \to x_0$. If $(n_k)$ is unbounded, pass to a subsequence $(u_{\varphi(k)})$ with strictly increasing indices $n_{\varphi(k)}$; then the subsequence meets each corkscrew index at most once, so its range is closed in the final topology and misses $x_0$, again a contradiction. Thus $x_0$ is not in the sequential closure of $A$, so the space is not Fréchet–Urysohn. $\blacksquare$
