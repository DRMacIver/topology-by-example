---
name: 'Countable compactness from $\alpha_4$ at a collapsed fibre'
kind: general
concerns:
  properties: [alpha-4, countably-compact, t1]
status: lean
lean: TopologyByExample.Alpha.countably_compact_of_collapse
---
## Statement

Let $f:X\times Y\to Z$ be a continuous closed map with
$f^{-1}(\{z\})=X\times\{t\}$. Assume $Y$ is [$T_1$](../properties/t1.md)
and some sequence $v_m\to t$ in $Y$ satisfies $v_m\ne t$ for every $m$.
If $Z$ has [$\alpha_4$](../properties/alpha-4.md), then $X$ is
[countably compact](../properties/countably-compact.md).

## Proof

Take a sequence $(x_n)$ in $X$. For each $n$ the sequence
$f(x_n,v_m)$ tends to $z$ as $m\to\infty$. The
[diagonal subsequence theorem](alpha-4-subsequence-diagonal.md)
gives strictly increasing $n_k$ and indices $m_k$ with
$f(x_{n_k},v_{m_k})\to z$. Put
$A=\{(x_{n_k},v_{m_k}):k\in\mathbb N\}$.
The image $f(\overline A)$ is closed, so it contains $z$. Thus
$(x,t)\in\overline A$ for some $x$.

For any neighbourhood $U$ of $x$ and any $N$, the product
$$U\times\bigl(Y\setminus\{v_{m_k}:k<N\}\bigr)$$
is a neighbourhood of $(x,t)$, because $Y$ is $T_1$ and all these
heights differ from $t$. Hence $x_{n_k}\in U$ for some
$n_k\ge k\ge N$. This makes $x$ a cluster point of the original
sequence. $\blacksquare$
