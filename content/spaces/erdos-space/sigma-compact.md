---
value: false
status: lean
lean: TopologyByExample.ErdosSpace.not_sigmaCompactSpace
---
Let $K_0, K_1, \dots$ be compact subsets of $E$. For each $n \in \mathbb{N}$, the image $C_n$ of $K_n$ under the $n$-th coordinate map is compact in $\mathbb{Q}$ and therefore has empty interior in $\mathbb{Q}$. Consequently, the nonempty open subset $(-2^{-n}, 2^{-n}) \cap \mathbb{Q}$ of $\mathbb{Q}$ is not contained in $C_n$, so we may choose $q_n \in \mathbb{Q} \setminus C_n$ with $\lvert q_n \rvert < 2^{-n}$. Then $q = (q_n)_{n \in \mathbb{N}}$ is square-summable and thus belongs to $E$, while $q \notin K_n$ for every $n$ because $q_n \notin C_n$.

A compact subset $C \subseteq \mathbb{Q}$ is also compact and hence closed in $\mathbb{R}$. If $C$ contained a nonempty rational interval $(a, b) \cap \mathbb{Q}$ with $a < b$, its closure in $\mathbb{R}$ would contain $[a, b]$, forcing $C$ to contain irrational numbers, a contradiction. Hence every compact subset of $\mathbb{Q}$ has empty interior in $\mathbb{Q}$. $\blacksquare$
