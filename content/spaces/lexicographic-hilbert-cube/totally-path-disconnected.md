---
value: true
status: lean
lean: TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
---
Suppose for contradiction that a continuous path $\gamma : [0, 1] \to K$ joins two distinct points $a$ and $b$. Reversing the path if necessary, we may assume $a < b$, and let $n \in \mathbb{N}$ be the least index where $a_n < b_n$.

For each $t \in (a_n, b_n)$, let $u^{(t)}, w^{(t)}, v^{(t)} \in K$ be the sequences that agree with $a$ (and $b$) on indices $k < n$, equal $t$ at index $n$, and have constant tails $0$, $\tfrac12$, and $1$ respectively for all $k > n$. Then $a < u^{(t)} < w^{(t)} < v^{(t)} < b$, so each open interval $J_t = (u^{(t)}, v^{(t)})$ is nonempty and contains $w^{(t)} \in [a, b]$. Every sequence $z \in J_t$ agrees with $a$ on indices $k < n$ and satisfies $z_n = t$, so the open intervals $J_t$ are pairwise disjoint as $t$ varies over $(a_n, b_n)$.

Because the image $\gamma([0, 1])$ is connected and contains $a$ and $b$, it contains the entire order interval $[a, b]$: for any $c \in (a, b)$ not in $\gamma([0, 1])$, the open rays $\{x : x < c\}$ and $\{x : x > c\}$ would separate $\gamma([0, 1])$. In particular $w^{(t)} \in \gamma([0, 1])$, so $\gamma^{-1}(J_t)$ is a nonempty open subset of $[0, 1]$ for every $t \in (a_n, b_n)$. These form uncountably many pairwise disjoint nonempty open subsets of $[0, 1]$, contradicting the separability (and hence countable chain condition) of $[0, 1]$. Thus every path in $K$ is constant. $\blacksquare$
