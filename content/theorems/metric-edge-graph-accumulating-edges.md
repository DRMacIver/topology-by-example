---
name: Sequences in graphs with accumulating edges
kind: general
concerns:
  properties: [frechet-urysohn, countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.MetricGraph.exists_tendsto_of_edges
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. A set $T\subseteq E$ *accumulates* at $x\in X$ if every neighbourhood of $x$ contains both ends of an edge in $T$. Suppose that $X$ has the following properties.

1. If $x\in X$ lies in the closure of each of the sets $S_0,S_1,\dots$, then there are points $x_n\in S_n$ with $x_n\to x$.
2. Every point $x\in X$ has a countable neighbourhood base, or the following holds: if each of the sets $T_0,T_1,\dots\subseteq E$ accumulates at $x$, then there are edges $i_n\in T_n$ such that the sequence of the first ends and the sequence of the second ends of $i_0,i_1,\dots$ both converge to $x$.

Then the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md) has the first property too.

## Proof

Let $y$ be a point of $G$ in the closure of each of the sets $S_0,S_1,\dots$. If $y$ has a countable neighbourhood base, then it has a decreasing one $W_0\supseteq W_1\supseteq\cdots$, and we choose $y_n\in S_n\cap W_n$. This applies to the inner points. It also applies to every vertex $x$ with a countable neighbourhood base $\{U_n\}$ of open sets in $X$, since the tubes $T(U_n,1/m)$ form a neighbourhood base at $x$ in $G$.

Let $y=x$ be a vertex for which the second case of 2 holds. For $n\in\mathbb N$ let $T_n$ be the set of all edges in $E$ that have an inner point in $S_n$. Let $C_n$ be the set of all $c\in X$ for which there is a point $w\in S_n$ with $w=c$, or with $w=(i,z)$ where $c$ is the first end of $i$ and $d(z,p)<\frac1{n+1}$, or $c$ is the second end of $i$ and $d(z,q)<\frac1{n+1}$.

For every $n$ the set $T_n$ accumulates at $x$, or $x\in\overline{C_n}$. Otherwise $x$ has an open neighbourhood $U$ that contains both ends of no edge in $T_n$ and that is disjoint from $C_n$. The tube $T(U,\frac1{n+1})$ contains a point $w\in S_n$. If $w$ is a vertex, then $w\in U\cap C_n$. If $w$ is an inner point of an edge $i$, then $i\in T_n$, so the ends of $i$ are not both in $U$. Hence the end near $w$ lies in $U\cap C_n$. In each case we have a contradiction.

Let $M$ be the set of all $n$ such that $T_n$ accumulates at $x$. By 2, applied to a sequence that contains exactly the sets $T_n$ with $n\in M$ and has $T_n$ at place $n$, there are edges $i_n\in T_n$ for $n\in M$ whose ends converge to $x$. (If $M$ is empty, this step is not needed. Otherwise fix $m\in M$ and put $T_m$ at the places $n\notin M$.) For $n\in M$ let $w_n\in S_n$ be an inner point of $i_n$. In the same way 1 gives points $c_n\in C_n$ for $n\notin M$ that converge to $x$. For $n\notin M$ let $w_n\in S_n$ be a point that shows $c_n\in C_n$.

Let $U$ be an open neighbourhood of $x$ and let $\varepsilon>0$. For all large $n\in M$ both ends of $i_n$ lie in $U$, and so $w_n\in T(U,\varepsilon)$. For all large $n\notin M$ we have $c_n\in U$ and $\frac1{n+1}<\varepsilon$, and again $w_n\in T(U,\varepsilon)$. Hence $w_n\to x$. $\blacksquare$
