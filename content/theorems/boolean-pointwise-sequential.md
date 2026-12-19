---
name: Sequential Boolean function spaces on zero-dimensional domains
kind: general
concerns:
  properties: [zero-dimensional, sequential, frechet-urysohn]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.frechet_of_sequential_bool
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md) and
give $2=\{0,1\}$ the discrete topology. If the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,2)$ is [sequential](../properties/sequential.md), then it is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

By the [clopen intersection criterion](sequential-boolean-clopen-alternative.md)
we may assume that some decreasing sequence of clopen sets in $X$
has nonopen intersection.

Let $A\subseteq C_p(X,2)$ and let $S$ be the set of limits of
sequences in $A$. Suppose $g_i\in S$ and $g_i\to f$. Choose
$u_{i,m}\in A$ with $u_{i,m}\to g_i$ as $m\to\infty$ for each $i$.
The disagreement sets
$$
W_{i,m}=\{x\in X:u_{i,m}(x)\ne g_i(x)\}
$$
are clopen. For fixed $i$ each point eventually lies outside $W_{i,m}$.

We seek a choice of one column per row so that each point lies in
only finitely many chosen disagreement sets. First fix any strictly
increasing sequence $M$ of column indices and any finite set $F\subseteq X$.
Put
$$
V_{n,j}=\bigcup_{i\le n}W_{i,M(j)}.
$$
For fixed $n$ each point eventually lies outside $V_{n,j}$ as $j$
increases. Choose $r_n\ge n$ so that $V_{n,j}$ misses $F$ whenever
$j\ge r_n$.

The characteristic functions of $V_{n,r_n+m}$ are continuous and
each row converges to zero. The
[convergent diagonal theorem](pointwise-convergent-diagonal.md)
gives $a_k\to\infty$ and indices $b_k$ such that the characteristic
functions of $V_{a_k,j_k}$, where $j_k=r_{a_k}+b_k$, converge to a
continuous function $h$. The clopen set $H=h^{-1}(0)$ contains $F$.
Since $j_k\ge a_k$, we can pass to a subsequence with $a_k\ge k$
and $j_k$ strictly increasing. Each $x\in H$ eventually lies outside
$V_{a_k,j_k}$, hence outside every $W_{i,M(j_k)}$ with $i\le k$.

The [diagonal theorem for clopen neighbourhoods](pointwise-clopen-diagonal.md)
now gives columns $d(k)$ such that each $x$ lies outside $W_{k,d(k)}$
for all sufficiently large $k$. Thus $u_{k,d(k)}(x)$ eventually agrees
with $g_k(x)$ at each $x$, so $u_{k,d(k)}\to f$. This proves $f\in S$.
Hence $S$ is sequentially closed and therefore closed. As $A\subseteq S$,
every point of $\overline A$ is a limit of a sequence in $A$.
$\blacksquare$
