---
name: 'A graph along which a two-variable bound is beaten infinitely often'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Grid.jumps
---
## Statement

Let $\{f_i\mid i\in I\}$ be an
[unbounded family](bounding-dominating-splitting-numbers.md) of functions
$\mathbb N\to\mathbb N$. For each $g:\mathbb N^2\to\mathbb N$ some $i$
satisfies
$$
g(n,f_i(n))\le f_i(n+1)
$$
for infinitely many $n$.

## Proof

Suppose otherwise. Each $f_i$ eventually obeys the recurrence inequality
$f_i(n+1)<g(n,f_i(n))$. For every possible starting pair $(N,k)$ define
a function $b_{N,k}$ with $b_{N,k}(N)=k$ and
$$
 b_{N,k}(n+1)=\max_{j\le b_{N,k}(n)}g(n,j)
 \qquad(n\ge N).
$$
Use zero before $N$. If the inequality holds from $N$ onwards and
$f_i(N)=k$, induction gives $f_i(n)\le b_{N,k}(n)$ for $n\ge N$.
Enumerate these functions as $b_0,b_1,\ldots$. Then
$n\mapsto\max_{j\le n} b_j(n)$ eventually bounds the whole family. $\blacksquare$
