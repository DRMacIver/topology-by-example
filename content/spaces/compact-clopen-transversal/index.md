---
name: Compact-transversal Cantor strip
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.ClopenTransversalSeed.Space
  module: TopologyByExample.Spaces.ClopenTransversalSeed
forms:
  subject: the compact-transversal Cantor strip
---
## Definition

Let $C$ be the middle-thirds Cantor set. Choose distinct coordinates
$b_{n,k}\in C$, for $n,k\in\mathbb N$, such that each set
$\{b_{n,k}:k\in\mathbb N\}$ is dense in $C$ and each coordinate is an
accumulation point of $C$ from both sides. Choose an enumeration $(q_n)$ of
$\mathbb Q$ without repetitions, and a bijection $j\mapsto(n(j),k(j))$
from $\mathbb N$ to $\mathbb N^2$. Write $b_j=b_{n(j),k(j)}$ and
$w_j=2^{-j}/64$. Put
$$
g(c)=\sum_{j=0}^{\infty}w_j
 \bigl(\sqrt{\max(c-b_j,0)}-\sqrt{\max(b_j-c,0)}\bigr),
\qquad z_j=(b_j,q_{n(j)}+g(b_j)).
$$
For $(c,t)\in C\times\mathbb R$, define
$$
F(c,t)=t+\sum_{j=0}^{\infty}w_j
 \frac{t-z_{j,2}}{|c-b_j|+|t-z_{j,2}|},
$$
where a summand with zero denominator is assigned value zero. Define $F_-$
and $F_+$ by assigning that summand the value $-w_j$ and $w_j$, respectively.
The three series converge uniformly after subtracting $t$.

For each $n$, put
$$
L_n(c)=F_-(c,q_n+g(c)),\qquad
U_n(c)=F_+(c,q_n+g(c)),
$$
$$
B_n=\{(c,t):L_n(c)\le t\le U_n(c)\},\qquad
M_n=\{(b_{n,k},F(z_j)):j\in\mathbb N,\ (n(j),k(j))=(n,k)\}.
$$
Thus $M_n$ retains one midpoint at each jump of $B_n$. Let
$$
R=(C\times\mathbb R)\setminus\bigcup_{n\in\mathbb N}(B_n\setminus M_n).
$$
The **compact-transversal Cantor strip** is
$$
Z=M_0\ \cup\ \{(c,t)\in R:t>U_0(c)\},
$$
with the subspace topology of $C\times\mathbb R$.

## Description

The space is [completely metrizable](completely-metrizable.md),
[second countable](second-countable.md), and
[totally disconnected](totally-disconnected.md), but
[not totally separated](totally-separated.md). It contains a
[proper compact Cantor set meeting every nonempty clopen subset](results/compact-transversal.md).
Consequently the complement of that compact set is a nonempty open set
containing no nonempty subset clopen in $Z$.
