---
value: false
status: lean
lean: TopologyByExample.SatSQ.LevelledHullCodedCylinder.not_weaklyLocallyCompactSpace
---
The empty word $e$ [has no compact neighbourhood](../coded-cylinder-space/weakly-locally-compact.md)
in $H$. We show that no point $(e,y_0)$ has a compact neighbourhood in $X$.

Suppose that $K$ is compact and contains an open set $U\ni(e,y_0)$. The first condition in the
definition of the open sets gives an open $N\ni e$ of $H$ and a number $a>y_0$ with
$(h,y_0)\in U$ for every $h\in N$. Let $C\subseteq H$ be the set of $h$ such that $(h,y)\in K$ for
some $y$, or $h\in G$ for some point $z_{G,t}\in K$. Then $N\subseteq C$, so $C$ is a neighbourhood
of $e$. We show that $C$ is compact, a contradiction.

Let $\{c_i\}_{i\in I}$ be an open cover of $C$. For a finite set $T\subseteq I$ put
$N_T=\bigcup_{i\in T}c_i$ and let $O_T$ consist of the points $(h,y)$ with $h\in N_T$ and the points
$z_{G,t}$ with $G\subseteq N_T$. Each $O_T$ is open: the first condition holds with $N=N_T$ and
$a=1$, and the second holds because $G\subseteq N_T$ passes to subsets of $G$. The sets $O_T$
increase with $T$ and cover $K$. For a point $(h,y)\in K$, choose $i$ with $h\in c_i$ and take
$T=\{i\}$. For a point $z_{G,t}\in K$, the finite set $G$ lies in $C$, so finitely many $c_i$ cover
it. As $K$ is compact and the family is directed, $K\subseteq O_T$ for a single finite $T$. Then
$C\subseteq N_T$ by the definition of $C$, so finitely many $c_i$ cover $C$. $\blacksquare$
