---
name: Pairs of points near an increasing sequence of closed sets
kind: general
concerns:
  properties: [separable, metrizable]
status: lean
lean: TopologyByExample.PointPairs.exists_pairs
---
## Statement

Let $L$ be a [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space, and let $K_0\subseteq K_1\subseteq\cdots$ be closed subsets of $L$. Let $E\subseteq L$ be a set that is disjoint from all $K_n$ and that has infinitely many points in every nonempty open subset of $L$. Then there are a countable set $I$ and points $x_i,y_i\in E$ for $i\in I$ such that all these points are different and the following statements hold.

1. For every $n$ every $s\in K_n$ has a neighbourhood $N$ in $L$ such that for all $t\in K_n\cap N$ and all open sets $U$ and $V$ with $s\in U$ and $t\in V$ there is some $i\in I$ with $x_i\in U$ and $y_i\in V$.
2. Let $W\subseteq L$ be open, and let $C_W$ be the set of all $x_i$ with $y_i\notin W$ and all $y_i$ with $x_i\notin W$. Then $(L\setminus W)\cup C_W$ is a countable intersection of open sets.

## Proof

We fix a metric $d$ of $L$ and let $r_n=1/(n+1)$. For every $n$ let $Q_n$ be a countable dense subset of $K_n$. Let $I$ be the set of all $(n,s,t,m)$ with $n,m\in\mathbb N$ and $s,t\in Q_n$ such that $d(s,t)<r_n$. This set is countable. We choose an injective map $e:I\to\mathbb N$. For $i=(n,s,t,m)$ let $n_i=n$ and $\rho_i=r_{n+e(i)}$. Every ball with positive radius contains infinitely many points of $E$. So we can choose, one after another, different points $x_i,y_i\in E$ with $d(x_i,s)<\rho_i$ and $d(y_i,t)<\rho_i$.

*The first statement.* Let $s\in K_n$, and let $N$ be the ball with centre $s$ and radius $r_n$. Let $t\in K_n\cap N$, and let $U$ and $V$ be as above. We choose $M$ so large that the balls with radius $2r_M$ around $s$ and $t$ are contained in $U$ and $V$ and that $2r_M<r_n-d(s,t)$. There are $s',t'\in Q_n$ with $d(s,s')<r_M$ and $d(t,t')<r_M$. Then $d(s',t')<r_n$. So $(n,s',t',m)\in I$ for all $m$. As $e$ is injective, there is some $m$ such that $e(i)>M$ for $i=(n,s',t',m)$. Then $\rho_i\le r_M$. So $d(x_i,s)<2r_M$ and $d(y_i,t)<2r_M$, and hence $x_i\in U$ and $y_i\in V$.

*The second statement.* If $W=L$, then the set in question is empty. Let $W\ne L$. For $k\in\mathbb N$ let $O_k$ be the open set of all points with distance less than $r_k$ from $L\setminus W$. Then
$$(L\setminus W)\cup C_W=\bigcap_{k\in\mathbb N}\big(O_k\cup(C_W\setminus O_k)\big),$$
because the intersection of all $O_k$ is $L\setminus W$. The union of two countable intersections of open sets is a set of the same kind. So it is enough to show that every set $S=C_W\setminus O_k$ is a countable intersection of open sets.

Let $a\in S$. Then $a$ is a point of a pair $(x_i,y_i)$ whose other point does not belong to $W$. So
$$r_k\le d(x_i,y_i)<r_{n_i}+2\rho_i\le 3r_{n_i},$$
and hence $n_i\le N$ for $N=3(k+1)$. So $a$ has a distance less than $\rho_i$ from some point of $K_{n_i}\subseteq K_N$.

We show that $S\cup K_N$ is closed. Let $b\in L$ be a point outside this set, and let $\delta>0$ be such that the ball with centre $b$ and radius $\delta$ is disjoint from $K_N$. If $a\in S$ is a point of a pair with the index $i$ as above and $d(a,b)<\delta/2$, then $\rho_i>\delta/2$. This holds only for finitely many $i$. So some neighbourhood of $b$ contains no point of $S\cup K_N$.

The set $S$ is contained in $E$, so it is disjoint from $K_N$. Hence $S=(S\cup K_N)\cap(L\setminus K_N)$ is the intersection of a closed set and an open set in a metrizable space. So it is a countable intersection of open sets. $\blacksquare$
