---
name: The remainder is a zero-set
status: lean
lean: TopologyByExample.GillmanJerisonLambda.exists_remainder_zeroSet
references:
- source: gillman-jerison
  locator: 6P.2, p. 97
---
## Statement

There is a continuous function $f : \Lambda \to \mathbb{R}$ with $f^{-1}(\{0\}) = \Lambda \setminus \mathbb{R}$.

## Proof

Since $\mathbb{R}$ is open in $\beta\mathbb{R}$, the remainder $\beta\mathbb{R} \setminus \mathbb{R}$ is closed in the compact Hausdorff (hence normal) space $\beta\mathbb{R}$. For each $n \in \mathbb{N}$, the compact interval $[-n, n]$ is closed in $\beta\mathbb{R}$ and disjoint from $\beta\mathbb{R} \setminus \mathbb{R}$, so by Urysohn's lemma there is a continuous function $g_n : \beta\mathbb{R} \to I$ equal to $0$ on $\beta\mathbb{R} \setminus \mathbb{R}$ and $1$ on $[-n, n]$.

The uniformly convergent series $F = \sum_{n = 0}^{\infty} 2^{-n-1} g_n$ defines a continuous function $F : \beta\mathbb{R} \to \mathbb{R}$ vanishing on $\beta\mathbb{R} \setminus \mathbb{R}$ and strictly positive on $\mathbb{R} = \bigcup_{n \in \mathbb{N}} [-n, n]$, so $F^{-1}(\{0\}) = \beta\mathbb{R} \setminus \mathbb{R}$. Restricting $F$ to $\Lambda$ yields a continuous function $f : \Lambda \to \mathbb{R}$ with $f^{-1}(\{0\}) = \Lambda \setminus \mathbb{R}$. $\blacksquare$
