---
name: A point closure obstructing countable paracompactness
kind: general
concerns:
  properties: [strongly-collectionwise-normal, lindelof, ultraconnected, countably-paracompact]
status: lean
lean: TopologyByExample.DiagonalPointClosures.obstruction
---
## Statement

Let $X$ be [strongly collectionwise normal](../properties/strongly-collectionwise-normal.md)
and [Lindelöf](../properties/lindelof.md). Suppose $X$ is
[not ultraconnected](../properties/ultraconnected.md) and
[not countably paracompact](../properties/countably-paracompact.md).
There is a point $x$ such that, writing
$$
D=\overline{\{x\}},\qquad
C=\{y\in X:\overline{\{y\}}\cap D\ne\emptyset\},
$$
the set $C$ is closed and proper, and for every countable family of closed
sets disjoint from $D$ each point of $C$ has an open neighbourhood missing
all members of the family.

## Proof

The space is [collectionwise normal](strongly-collectionwise-normal-implies-collectionwise-normal.md)
and hence [normal](collectionwise-normal-implies-normal.md).

*Choosing the point.* By [Ishikawa's criterion](countably-paracompact-closed-sequence-criterion.md)
there are decreasing closed sets $F_n$ with empty intersection such that
all open expansions $G_n\supseteq F_n$ have
$\bigcap_n\overline{G_n}\ne\emptyset$.

Some point $x$ has closure meeting every $F_n$. Otherwise normality gives
each point an open neighbourhood whose closure misses some $F_n$. Choose
a countable subcover $(V_j)$, with $\overline{V_j}$ disjoint from $F_{i_j}$.
The space is nonempty since it is not ultraconnected, so repetitions may
be used. The open sets
$$
G_n=X\setminus\bigcup_{\substack{j\le n\\i_j\le n}}\overline{V_j}
$$
contain $F_n$. Each $V_j$ misses $\overline{G_n}$ for
$n\ge\max(j,i_j)$, contradicting the choice of the $F_n$.

*The set $C$.* Define $D,C$ from this $x$. Each point outside $C$ has
an open neighbourhood with closure disjoint from $D$, by normality.
This neighbourhood misses $C$, so $C$ is closed.
Take two disjoint nonempty closed sets and separate them by disjoint
open sets. If $C=X$, the closure of each point meets $D$, so both closed
sets meet $D$. Their open neighbourhoods would both contain $x$.

*Avoiding countably many closed sets.* The empty family poses no
restriction. List a nonempty countable family as $(H_n)$, allowing
repetitions, where each $H_n$ is closed and misses $D$.
The open sets
$$
X\setminus D,\qquad
V_n'=X\setminus\left(F_n\cup\bigcup_{j\le n}H_j\right)
$$
cover $X$. The union $R$ of their squares is a neighbourhood of the
diagonal. Take diagonal neighbourhoods $S,T$ with $T\circ T\subseteq S$
and $S\circ S\subseteq R$.

Fix $y\in C$. For each $p\in D$ we have $(p,x),(x,y)\in T$.
Indeed, any two points whose closures meet belong together to an open set
with square in $T$, by taking such a neighbourhood at a common closure
point. Thus $(p,y)\in S$ for every $p\in D$.

Take an open neighbourhood $U$ of $y$ with $U\times U\subseteq S$.
For $z\in U$ and $n\in\mathbb N$, choose $p\in D\cap F_n$.
Then $(p,z)\in R$, so both belong to some $V_m'$. Since $p\in F_n$
we have $m>n$, whence $z\notin H_n$. Thus $U$ misses every $H_n$.
$\blacksquare$
