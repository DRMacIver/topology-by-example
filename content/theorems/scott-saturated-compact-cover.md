---
name: Increasing saturated covers in Scott spaces
kind: general
concerns:
  properties: [scott, compact, sigma-relatively-compact]
status: lean
lean: TopologyByExample.ScottCovers.absorbs_relative
---
## Statement

Let $X$ have the [Scott topology](../properties/scott.md).
If $C_0\subseteq C_1\subseteq\cdots$ are upper sets for the
specialisation preorder and cover $X$, every
relatively compact subset of $X$ is contained in
some $C_n$.

## Proof

Here a set is relatively compact if every open cover of the whole space has a finite subfamily covering the set. This includes every [compact](../properties/compact.md) subset.

Suppose a relatively compact set $K$ lies in none of the $C_n$. Choose
$x_n\in K\setminus C_n$ and put
$$
V_m=\{y\in X:y\not\le x_n\text{ for every }n\ge m\}.
$$
Then $V_m$ is upper and contains $C_m$, since for $n\ge m$ an
element of $C_m$ below $x_n$ would put $x_n$ in $C_n$.

Let $D$ be a nonempty directed set with supremum in $V_m$.
Choose $d\in D$ and $k$ with $d\in C_k$. For each $n$ with
$m\le n\le k$ some element of $D$ does not lie below $x_n$,
since otherwise the supremum would lie below $x_n$. Take a common
upper bound in $D$ for these finitely many elements and $d$.
This bound belongs to $V_m$, since $d$ itself lies in $V_k$.
Thus each $V_m$ is Scott open.

The $V_m$ form an increasing open cover of $X$, so some $V_m$
contains $K$. This contradicts $x_m\notin V_m$. $\blacksquare$
