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

If $X_0, X_1, X_2, \dots$ are sequentially compact spaces, then so is their
product $\prod_n X_n$.

## Proof

Let $(z^k)_{k \in \mathbb{N}}$ be a sequence in $\prod_n X_n$, and write
$z^k_n$ for the $n$-th coordinate of $z^k$. We choose infinite sets
$\mathbb{N} \supseteq S_0 \supseteq S_1 \supseteq \cdots$ and points
$y_n \in X_n$ inductively: given $S_{n-1}$ (with $S_{-1} = \mathbb{N}$),
sequential compactness of $X_n$ applied to $(z^k_n)_{k \in S_{n-1}}$, taken in
increasing order of $k$, gives an infinite $S_n \subseteq S_{n-1}$ such that
$z^k_n \to y_n$ as $k \to \infty$ in $S_n$. Let $k_j$ be the $j$-th element of
$S_j$ that exceeds $k_{j-1}$ (the diagonal). Then $k_0 < k_1 < \cdots$, and for
each $n$ all $k_j$ with $j \ge n$ lie in $S_n$, so $z^{k_j}_n \to y_n$ as
$j \to \infty$. A sequence in a product converges exactly when every coordinate
converges, since a basic neighbourhood of $y = (y_n)$ restricts only finitely
many coordinates. So $z^{k_j} \to y$. $\blacksquare$
