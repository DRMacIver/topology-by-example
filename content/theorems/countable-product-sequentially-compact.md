---
name: Countable products of sequentially compact spaces are sequentially compact
kind: general
status: lean
lean: TopologyByExample.seqCompactSpace_pi_nat
concerns:
  properties: [sequentially-compact]
  operators: [countable-power]
references:
  - {source: engelking, locator: "Theorem 3.10.35", note: "countable products of sequentially compact spaces; as cited by π-Base for sequential compactness"}
---
## Statement

If $X_0, X_1, X_2, \dots$ are
[sequentially compact](../properties/sequentially-compact.md) spaces, then so is
their product $\prod_n X_n$.

## Proof

Let $(z^k)_{k \in \mathbb{N}}$ be a sequence in $\prod_n X_n$, and write $z^k_n$
for the $n$-th coordinate of $z^k$. We find a subsequence whose coordinates
all converge.

*Construction.* We choose infinite sets
$\mathbb{N} \supseteq S_0 \supseteq S_1 \supseteq \cdots$ and points
$y_n \in X_n$ inductively. Put $S_{-1} = \mathbb{N}$. Given $S_{n-1}$, apply
sequential compactness of $X_n$ to the sequence $(z^k_n)_{k \in S_{n-1}}$, taken
in increasing order of $k$. This gives an infinite $S_n \subseteq S_{n-1}$ and
$y_n \in X_n$ such that $z^k_n \to y_n$ as $k \to \infty$ in $S_n$.

*The diagonal.* Choose $k_j \in S_j$ with $k_j > k_{j-1}$ for each $j \ge 1$, and
$k_0 \in S_0$; this is possible because each $S_j$ is infinite. Then
$k_0 < k_1 < \cdots$, and for each $n$ all $k_j$ with $j \ge n$ lie in $S_n$, since
$S_j \subseteq S_n$. So $(z^{k_j}_n)_{j \ge n}$ is a subsequence of
$(z^k_n)_{k \in S_n}$, and $z^{k_j}_n \to y_n$ as $j \to \infty$, for every $n$.

*Convergence in the product.* Let $y = (y_n)$. A basic neighbourhood of $y$
restricts only finitely many coordinates, so a sequence in the product converges
to $y$ as soon as each coordinate converges to the corresponding coordinate of
$y$. Hence $z^{k_j} \to y$, and $\prod_n X_n$ is sequentially compact.
$\blacksquare$
