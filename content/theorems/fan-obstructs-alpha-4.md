---
name: "Convergent sequences whose diagonals avoid the limit obstruct $\\alpha_{4}$"
kind: general
concerns: {properties: [alpha-4]}
status: lean
lean: TopologyByExample.Alpha.not_four_of_fan
---
## Statement

Suppose the points $p_{nk}$, indexed by $(n,k)\in\mathbb N^2$, are
all distinct and $p_{nk}\to x$ as $k\to\infty$ for every $n$. If every
diagonal $\{p_{n,d(n)}:n\in\mathbb N\}$ misses some neighbourhood of
$x$, then the space fails $\alpha_4$.

## Proof

Let $S_n=\{p_{nk}:k\in\mathbb N\}$. If $A$ meets infinitely many
$S_n$, choose one point of $A\cap S_n$ whenever possible and choose
arbitrarily on the other rows. A neighbourhood missing this diagonal
omits infinitely many distinct points of $A$, so $A$ cannot converge to $x$. $\blacksquare$
