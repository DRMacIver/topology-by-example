---
name: Countable products of sequentially compact spaces are sequentially compact
kind: general
status: lean
lean: TopologyByExample.seqCompactSpace_pi
concerns:
  properties: [sequentially-compact]
  operators: [countable-power]
references:
  - {source: engelking, locator: "Theorem 3.10.35", note: "countable products of sequentially compact spaces; as cited by π-Base for sequential compactness"}
---
## Statement

If $I$ is a countable set and $X_i$, $i \in I$, are
[sequentially compact](../properties/sequentially-compact.md) spaces, then their
product $\prod_{i \in I} X_i$ is sequentially compact.

## Proof

If $I$ is empty, the product is a one-point space, in which every sequence
converges. Otherwise, since $I$ is countable and nonempty, there is a surjection
$e : \mathbb{N} \to I$ (it may take some values more than once, as it must when
$I$ is finite). Write $Y_n = X_{e(n)}$.

Let $(z^k)_{k \in \mathbb{N}}$ be a sequence in $\prod_{i \in I} X_i$, and write
$w^k_n = z^k_{e(n)} \in Y_n$ for its $e(n)$-th coordinate. We find a subsequence
along which $(w^k_n)$ converges for every $n$.

*Construction.* We choose infinite sets
$\mathbb{N} \supseteq S_0 \supseteq S_1 \supseteq \cdots$ and points
$y_n \in Y_n$ inductively. Put $S_{-1} = \mathbb{N}$. Given $S_{n-1}$, apply
sequential compactness of $Y_n$ to the sequence $(w^k_n)_{k \in S_{n-1}}$, taken
in increasing order of $k$. This gives an infinite $S_n \subseteq S_{n-1}$ and
$y_n \in Y_n$ such that $w^k_n \to y_n$ as $k \to \infty$ in $S_n$.

*The diagonal.* Choose $k_j \in S_j$ with $k_j > k_{j-1}$ for each $j \ge 1$, and
$k_0 \in S_0$; this is possible because each $S_j$ is infinite. Then
$k_0 < k_1 < \cdots$, and for each $n$ all $k_j$ with $j \ge n$ lie in $S_n$, since
$S_j \subseteq S_n$. So $(w^{k_j}_n)_{j \ge n}$ is a subsequence of
$(w^k_n)_{k \in S_n}$, and $w^{k_j}_n \to y_n$ as $j \to \infty$, for every $n$.

*Convergence in the product.* For each $i \in I$ choose $n$ with $e(n) = i$ and
put $x_i = y_n$; then $z^{k_j}_i \to x_i$ as $j \to \infty$. Let
$x = (x_i)_{i \in I}$. A basic neighbourhood of $x$ restricts only finitely many
coordinates, so a sequence in the product converges to $x$ as soon as each
coordinate converges to the corresponding coordinate of $x$. Hence
$z^{k_j} \to x$, and $\prod_{i \in I} X_i$ is sequentially compact.
$\blacksquare$
