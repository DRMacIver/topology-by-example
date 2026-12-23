---
name: 'Halpern–Läuchli for finite products with an infinite-set parameter'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ParameterizedHL.parametrized_halpern_lauchli
---
## Statement

Fix $d\ge 0$ finite and a nonempty finite set $D$.
For every $k\in\mathbb N$ and $t\subseteq\{0,\ldots,k-1\}$ let
$g(k,t,\cdot)\colon(2^k)^d\to D$ be a colouring of tuples of binary strings.

There exist nonempty perfect sets $P_j\subseteq 2^{\mathbb N}$ for
$j<d$, an infinite $A\subseteq\mathbb N$ and a colour $e\in D$ such
that every infinite $B\subseteq A$ has infinitely many $k\in B$ with
$$
g(k,B\cap k,u)=e
\quad\text{for every }u\in\prod_{j<d}(P_j\mathbin{\upharpoonright}k).
$$
Here $B\cap k$ consists of the elements of $B$ below $k$ and
$P_j\mathbin{\upharpoonright}k$ consists of the first $k$ bits of the
branches in $P_j$. A *perfect* set is closed with no isolated points.

## Proof

Use the [positive level theorem](halpern-lauchli-positive-levels.md)
with $S=\mathbb N$ and the ideal of finite sets. To obtain an infinite
diagonal for decreasing infinite sets $R_n$, choose a first point in
$R_0$ and after each $i$ choose a larger point in $R_{i+1}$. Every
later choice lies in $R_{i+1}$ by monotonicity. $\blacksquare$
