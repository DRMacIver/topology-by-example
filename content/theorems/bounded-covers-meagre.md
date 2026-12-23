---
name: Bounded selections make a codense set meagre
kind: general
concerns:
  properties: [metrizable, second-countable]
status: lean
lean: TopologyByExample.SelectionPrinciples.BoundedCovers.isMeagre
---
## Statement

Let $Y$ be a separable metric space and let $L\subseteq Y$ have dense complement. Suppose that for every sequence of open
covers $(U_{m,i})_{i\in\mathbb N}$ of $L$ there is $b\colon\mathbb N\to\mathbb N$ such that for each $x\in L$ and all
sufficiently large $m$ we have $x\in U_{m,i}$ for some $i\le b(m)$. Then $L$ is meagre in $Y$.

## Proof

We may assume that $Y\neq\varnothing$. Choose a sequence $(p_m)$ in $Y\setminus L$ in which each term occurs infinitely often and whose set of terms is dense
in $Y$. For each $m$ the sets
$$
U_{m,i}=\{x\in L:d(x,p_m)>1/(i+1)\}
$$
cover $L$, since $p_m\notin L$. Let $b$ be as in the hypothesis and put
$$
E_M=\{y\in Y:d(y,p_m)\ge 1/(b(m)+1)\text{ for all }m\ge M\}.
$$
The set $E_M$ is closed. It contains no $p_n$, because $p_n=p_m$ for some $m\ge M$. As the terms are dense, $E_M$ is nowhere
dense. If $x\in L$, then for all sufficiently large $m$ some $i\le b(m)$ satisfies $d(x,p_m)>1/(i+1)\ge1/(b(m)+1)$. So
$L\subseteq\bigcup_ME_M$. $\blacksquare$
