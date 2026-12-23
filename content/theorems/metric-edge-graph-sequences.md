---
name: Sequences in graphs with metric edges
kind: general
concerns:
  properties: [frechet-urysohn, countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.MetricGraph.exists_tendsto
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Suppose that $X$ has the following properties.

1. If $x\in X$ lies in the closure of each of the sets $S_0,S_1,\dots$, then there are points $x_n\in S_n$ with $x_n\to x$.
2. Every point $x\in X$ has a countable neighbourhood base, or it has a neighbourhood $U$ such that every edge in $E$ with both ends in $U$ has $x$ as an end.

Then the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md) has the first property too.

## Proof

Let $y$ be a point of $G$ in the closure of each of the sets $S_0,S_1,\dots$. If $y$ has a countable neighbourhood base, then it has a decreasing one $W_0\supseteq W_1\supseteq\cdots$, and we choose $y_n\in S_n\cap W_n$. This applies to the inner points. It also applies to every vertex $x$ with a countable neighbourhood base $\{U_n\}$ of open sets in $X$, since the tubes $T(U_n,1/m)$ form a neighbourhood base at $x$ in $G$.

Let $y=x$ be a vertex with a neighbourhood $U$ as in the second case of 2. We may take $U$ to be open. For $n\in\mathbb N$ let $C_n$ be the set of all $c\in X$ for which there is a point $w\in S_n$ of one of the following kinds.

- $w=c$.
- $w$ is an inner point of an edge with ends $x$ and $c$.
- $w=(i,z)$, where $c$ is the first end of $i$ and $d(z,p)<\frac1{n+1}$, or $c$ is the second end of $i$ and $d(z,q)<\frac1{n+1}$.

We show that $x\in\overline{C_n}$. Let $V\subseteq U$ be an open neighbourhood of $x$. The tube $T(V,\frac1{n+1})$ contains a point $w\in S_n$. If $w$ is a vertex, then $w\in V\cap C_n$. If $w$ is an inner point of an edge with both ends in $V$, then one end is $x$, and the other end lies in $V\cap C_n$. In the remaining cases the end near $w$ lies in $V\cap C_n$.

By 1 there are points $c_n\in C_n$ with $c_n\to x$. Let $w_n\in S_n$ be a point that shows $c_n\in C_n$. If $V$ is an open neighbourhood of $x$ and $\varepsilon>0$, then $c_n\in V$ and $\frac1{n+1}<\varepsilon$ for all large $n$, and so $w_n\in T(V,\varepsilon)$. Hence $w_n\to x$. $\blacksquare$
