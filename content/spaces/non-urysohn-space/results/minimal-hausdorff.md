---
name: Minimality of the Hausdorff topology
status: lean
lean: TopologyByExample.NonUrysohn.minimal_hausdorff
order: 5
references:
  - {source: steen-seebach-2e, locator: "Example 100, pp. 119–120"}
---
## Statement

The topology $\tau$ of $X$ is *minimal Hausdorff*: if $\sigma\subseteq\tau$
is a Hausdorff topology on the same set, then $\sigma=\tau$.

## Proof

The topology $\tau$ is [Hausdorff](../t2.md). Write
$$K_n=\{c_n\}\cup\{x_{n,m},y_{n,m}:m\in\mathbb{N}\}.$$
Each $K_n$ is compact in $\tau$: each of its two sequences converges to $c_n$,
so a neighbourhood of $c_n$ leaves only finitely many points of $K_n$ uncovered.
A finite union of columns is therefore compact in $\tau$, and remains compact
in the coarser topology $\sigma$.

Let $O$ be $\tau$-open and $z\in O$. For each pole $q\ne z$, choose disjoint
$\sigma$-open neighbourhoods $U_q$ of $z$ and $V_q$ of $q$. Since $U_q$ is
open and misses $V_q$, it misses $\overline{V_q}^{\sigma}$ as well. Put
$U=\bigcap_{q\ne z}U_q$.

The sets $V_q$ are also $\tau$-open. If $q=a$, then $V_q$ contains some $A_N$;
its $\sigma$-closure therefore contains every $x_{n,m}$ with $n\ge N$, and
every $c_n$ with $n\ge N$, since $x_{n,m}\to c_n$ in both topologies.
For $q=b$, the same argument uses $B_N$ and the points $y_{n,m}$.
Consequently, if $z$ is neither pole, $U$ misses every sufficiently late
column. If $z=a$, then $U$ misses the $y$-points and column limits in every
sufficiently late column, while $O$ contains the $x$-points in all sufficiently
late columns. The case $z=b$ follows by exchanging the two sides. Also,
$U\setminus O$ contains no pole. Hence in every case there is $L$ such that
$$U\setminus O\subseteq K=\bigcup_{n<L}K_n.$$

The set $K\setminus O$ is closed in the compact space $K$, so it is compact
in $\tau$ and then in $\sigma$. Because $\sigma$ is Hausdorff, it is
$\sigma$-closed. Thus $U\setminus(K\setminus O)$ is a $\sigma$-open
neighbourhood of $z$ contained in $O$. Every point of $O$ has such a
neighbourhood, so $O$ is $\sigma$-open. This proves $\tau\subseteq\sigma$,
and therefore equality. $\blacksquare$
