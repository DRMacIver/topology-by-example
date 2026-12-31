---
name: Separating countable closed sets in a product slice
kind: general
concerns:
  properties: [pseudonormal, zero-dimensional]
  operators: [product]
status: lean
lean: TopologyByExample.PseudonormalSpace.separatedNhds_slice
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md) and
[zero-dimensional](../properties/zero-dimensional.md). Let $v$ be a point
of a space $V$ such that every open neighbourhood of $v$ contains the
closure of some open neighbourhood of $v$.

Let $C$ be a countable closed subset of $X$. If $U$ is open in the
[product](../operators/product.md) $X\times V$ and contains $C\times\{v\}$,
then $C\times\{v\}$ and the complement of $U$ have disjoint open
neighbourhoods.

## Proof

If $C$ is empty, the empty set and the entire product suffice.
Otherwise enumerate $C$ as $(x_n)_{n\in\mathbb{N}}$, allowing
repetitions. At $(x_n,v)$ take an open rectangle inside $U$.
Shrink its first factor to a clopen
neighbourhood $P_n$ of $x_n$, and its second factor to an open
neighbourhood $W_n$ of $v$ whose closure stays in that factor. Thus
$P_n\times\overline{W_n}\subseteq U$.

Put $Q_n=P_n\setminus\bigcup_{k<n}P_k$. These sets are clopen since
only finitely many earlier sets are removed. They are pairwise disjoint
and have the same union $D$ as the $P_n$. In particular $C\subseteq D$.
By pseudonormality there are disjoint open sets $G,H$ in $X$ with
$C\subseteq G$ and $X\setminus D\subseteq H$.

Consider the open sets
$$
 A=\bigcup_n (G\cap Q_n)\times W_n,\qquad
 B=(H\times V)\cup\bigcup_n Q_n\times(V\setminus\overline{W_n}).
$$
The first contains $C\times\{v\}$. For $(x,y)$ outside $U$, either
$x\in H$ or $x\in Q_n$ for some $n$. In the latter case
$y\notin\overline{W_n}$, so in either case $(x,y)\in B$.

A point of $A$ has first coordinate in $G$, hence outside $H$.
That coordinate lies in just one $Q_n$, and the second coordinate
belongs to $W_n$, ruling out membership in $B$. $\blacksquare$
