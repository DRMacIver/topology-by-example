---
name: "An arc-connected tree with prescribed discrete endpoints"
kind: general
concerns:
  properties: [arc-connected, discrete, totally-disconnected, t2]
status: lean
lean: TopologyByExample.ArcSize.Directions.realize
---
## Statement

Call a set with totally disconnected complement a dispersion set.
Let $A$ be infinite. Suppose $(P_x)_{x\in L}$ is a cover of
$A^{\mathbb N}$ by nonempty sets such that $P_x\setminus P_y$
is nonempty for all $x\ne y$. There is an arc-connected space with a
closed discrete copy of $L$ and a dispersion set of size at most $|A|$.
If the $P_x$ are singletons the space can be taken Hausdorff.

## Proof

For $b\in A^{\mathbb N}$, $0\le t\le1$ and
$(n,a)\in\mathbb N\times A$ put
$$
v_b(t)_{n,a}=\mathbf 1_{\{b_n=a\}}\max(0,t-n(1-t)).
$$
Take all distinct pairs $(t,v_b(t))$ for $t<1$ as nodes, and add a
disjoint copy of $L$ at height one. All nodes at height zero coincide
at a common root. For each $b\in P_x$ define a ray as the map on
$[0,1]$ given by $(t,v_b(t))$ below height one and by $x$ at one.
Call a set open exactly when all these maps pull it back to open sets.

Every subset of $L$ is closed since each inverse image is empty or
$\{1\}$. Height and the coordinates of $(1-t)v_b(t)$, extended by
zero on $L$, are continuous. They separate any pair of points unless
both are in $L$. When each $P_x$ consists of a single word, use the
coordinates of $v_b(t)$ itself, extended at $x$ by $v_b(1)$ for its
unique word. These continuous functions also distinguish the labels.

For a word $b$ take the set $O_b$ of nodes $(t,v)$ with $v\ne v_b(t)$
and labels $x$ with $b\notin P_x$. It is open. On a ray for $c\in P_y$
the condition below one is $v_c(t)\ne v_b(t)$. If $y\in O_b$ then
$c\ne b$, so the inequality holds at one as well.

To join two distinct points take two rays stopped at those points. If both
points are labels $x,y$, choose $b\in P_x\setminus P_y$ and
$c\in P_y\setminus P_x$. Within the union of the rays, $O_c,O_b$
separate $x,y$ by disjoint open sets. Thus in every case the union
is Hausdorff. The common root gives a path inside this union, hence
an arc by [erasing loops](hausdorff-path-contains-arc.md).

Below height one only a finite prefix of each word is visible at
each fixed height. The union of the rational levels below one thus
has cardinality at most $|A|$. A connected subset missing it has
constant height. At height one it lies in the discrete copy of $L$.
At any lower fixed height each continuous coordinate has at most two
possible values, hence is constant on the subset. This proves total
disconnectedness of the complement. $\blacksquare$
