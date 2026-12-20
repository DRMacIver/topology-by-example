---
name: Countable boxes of bounded multiplicity in a ccc space
kind: general
concerns:
  properties: [countable-chain-condition]
status: lean
lean: TopologyByExample.PiBounds.bounded_boxes
---
## Statement

Let $X$ satisfy the [countable chain condition](../properties/countable-chain-condition.md).
For $i\in I$ let $B_i=\prod_{n\in\mathbb N}U_{in}$, where every $U_{in}$
is a nonempty open subset of $X$. Suppose some $d\in\mathbb N$ bounds
the size of each finite $F\subseteq I$ for which at every coordinate
$n$ there is a point of $X$ belonging to every $U_{in}$ with $i\in F$.
Then $|I|\le\mathfrak c$.

## Proof

*Pairwise disjoint boxes.* For $i\ne j$ let $k(i,j)$ be a coordinate
at which $U_{in}$ and $U_{jn}$ are disjoint. Such a coordinate exists
by choice. We use the [countable colouring argument](gdelta-points-countable-spread-implies-cardinality-at-most-c.md)
to show that $|I|>\mathfrak c$ would yield uncountably many indices
with one common separating coordinate.

Starting with the empty set, construct $D\subseteq I$ in $\omega_1$
stages. Given the indices chosen so far, for each countable subset
$A$ of them and each function $s:A\to\mathbb N$ realised as
$i\mapsto k(i,j)$ by some $j\in I\setminus A$, adjoin one such $j$.
Take unions at limits. At most $\mathfrak c$ indices are chosen since
$\mathfrak c^{\aleph_0}=\mathfrak c$ and $\aleph_1\le\mathfrak c$.
Every countable subset of $D$ occurs by a countable stage.

If $y\in I\setminus D$, recursively choose distinct $i_\alpha\in D$
for $\alpha<\omega_1$ such that $k(i_\beta,i_\alpha)=k(i_\beta,y)$
for every $\beta<\alpha$. The earlier indices form a countable set
and $y$ realises the required function. For uncountably many $\beta$
the integer $k(i_\beta,y)$ has one value $n$. The corresponding
$U_{i_\beta n}$ are pairwise disjoint, contradicting the countable
chain condition.

*Bounded multiplicity.* Induct on $d$. For $d=0$ no single index is
possible. For $d>0$ consider the nonempty intersections of boxes
indexed by $d$-element subsets of $I$. Two different such subsets
give disjoint intersections since their union has more than $d$
indices. The intersections are boxes of nonempty open sets, so there
are at most $\mathfrak c$ of them. Remove all indices in those subsets,
at most $\mathfrak c$ in total. The remaining family has multiplicity
at most $d-1$, so induction gives the bound. $\blacksquare$
