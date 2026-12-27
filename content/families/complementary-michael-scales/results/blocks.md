---
name: 'Alternating blocks'
order: 11
status: lean
lean: TopologyByExample.MichaelScale.split
---
## Statement

Let $P,Q$ be infinite subsets of $\mathbb N$ and $g:\mathbb N\to\mathbb N$.
There are complementary infinite sets $a,b$ such that $g(n)<a(n)$
on an infinite subset of $P$ and $g(n)<b(n)$ on an infinite subset of $Q$.

## Proof

Choose $p_j\in P$ and $q_j\in Q$ alternately with
$$
  \max(p_j,g(p_j))<q_j,\qquad
  \max(q_j,g(q_j))<p_{j+1}.
$$
Take $b$ to be the union of the intervals
$[p_j,\max(p_j,g(p_j))]$ and $a$ its complement. Each contains
infinitely many of the chosen points. Since $a(p_j)\ge p_j$ and
the interval starting at $p_j$ is disjoint from $a$, we have
$a(p_j)>g(p_j)$. The interval from $q_j$ through $\max(q_j,g(q_j))$
is disjoint from $b$, giving $b(q_j)>g(q_j)$. $\blacksquare$
