---
name: 'Small projected closures and a meagre remainder give the strong Choquet property'
kind: general
concerns:
  properties: [strongly-choquet, completely-metrizable, baire]
status: lean
lean: TopologyByExample.RigidTraces.projected_strategy
---
## Statement

Let $g:Y\to P$ be continuous with $P$
[completely metrizable](../properties/completely-metrizable.md). Write
$R=g[Y]$ and suppose $\overline R\setminus R$ is [meagre](../glossary/meagre-and-nowhere-dense.md) in $P$.
Assume that for every neighbourhood $U$ of $y$ in $Y$ and every
dense open $D$ in $P$ there is a neighbourhood $V\subseteq U$ of $y$
satisfying
$$
g^{-1}[\overline{g[V]}]\subseteq U,\qquad
\overline{g[V]}\subseteq\{g(y)\}\cup D.
$$
Then $Y$ is [strongly Choquet](../properties/strongly-choquet.md).

## Proof

Take a complete metric on $P$ and dense open sets $D_n$ whose
intersection misses $\overline R\setminus R$. Given the marked
neighbourhood $(y_n,U_n)$ in round $n$, first intersect $U_n$ with
the inverse image of the ball of radius $1/(n+1)$ about $g(y_n)$.
Apply the hypothesis to this intersection and $D_n$ to get the
reply $V_n$.

In a legal run every $y_m$ for $m\ge n$ belongs to $V_n$, so
$(g(y_m))$ is Cauchy. Its limit $z$ belongs to every
$\overline{g[V_n]}$. If it equals a marked image it belongs to $R$.
Otherwise $z\in\overline R\cap\bigcap_n D_n\subseteq R$. Any
preimage of $z$ lies in all the original $U_n$ by the first inclusion. $\blacksquare$
