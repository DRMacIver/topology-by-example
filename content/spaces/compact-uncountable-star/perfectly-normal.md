---
value: false
status: lean
lean: TopologyByExample.CompactUncountableStar.not_perfectlyNormalSpace
---
## Proof

Because $X$ is [Hausdorff](t2.md), the singleton $\{\infty\}$ is closed in $X$. We show that $\{\infty\}$ is not a $G_\delta$ set. Suppose for contradiction that $\{\infty\} = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n$ open in $X$. For each $n \in \mathbb{N}$, the set $K_n = Y \setminus U_n$ is compact in $Y$, so its image $\pi_1(K_n)$ under the continuous projection onto the discrete space $D$ is compact and therefore finite. The union $B = \bigcup_{n \in \mathbb{N}} \pi_1(K_n)$ is countable. Since $D$ is uncountable, there exists $r \in D \setminus B$. Then $(r, 0) \notin K_n$ for every $n \in \mathbb{N}$, so $(r, 0) \in \bigcap_{n \in \mathbb{N}} U_n = \{\infty\}$, a contradiction. $\blacksquare$
