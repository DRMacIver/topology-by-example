---
name: Construction of the family of traces
order: 1
status: lean
lean: TopologyByExample.LuzinTraces.exists_family
---
## Statement

There exists a family $(A_i)_{i<\omega_1}$ of infinite subsets of
$\mathbb N$ with pairwise finite intersections, separated initial
segments and the Luzin condition of the [definition](../index.md).

## Proof

*The inductive requirements.* Work on $Q=\mathbb N^3$ and call the
first two coordinates of a point its *colour* and *height*. A subset
of $Q$ is *thin* if it has only finitely many points of height at
most $m$ for every $m\in\mathbb N$.

At stage $i$ choose $A_i\subseteq S_i\subseteq Q$ with $S_i$ thin
and $A_i$ containing arbitrarily high points of every colour.
Require the following.

1. For $j<i$, both $S_j\setminus S_i$ and $A_i\cap S_j$ are finite.
2. For every $m$, all but finitely many $j<i$ have a point of height
   greater than $m$ in $A_j\cap A_i$.
3. For every $k,m$, all but finitely many $j<i$ have a point of
   colour $k$ and height greater than $m$ in $A_j\setminus S_i$.

*Avoiding old separators.* Suppose all earlier choices have been
made. Fix a finite set $F$ of earlier indices, a colour $k$ and a
height $m$. For all but finitely many $t<i$ we can choose a point
of $A_t$ of colour $k$ above height $m$ outside every $S_a$ for
$a\in F$.

For $F=\varnothing$ this follows from the choice of $A_t$.
Otherwise let $j=\max F$. Raise the height bound to cover the
finite set $\bigcup_{a\in F}(S_a\setminus S_j)$. It now suffices
to avoid $S_j$. For all but finitely many $t<j$ this is possible
by requirement 3 at stage $j$. For $j<t<i$ use the unbounded heights
of colour $k$ in $A_t$ and the finiteness of $A_t\cap S_j$.
The single index $j$ can be discarded.

*Choosing points from the earlier traces.* Since $i$ is countable,
choose an injection $e:i\to\mathbb N$. Write
$F_n=\{t<i:e(t)\le n\}$. We make two selections using the following
rule. In each selection, for each fixed $n$, the request of level
$n$ can be met for all but finitely many $t<i$. For each $t$, use
the largest feasible level $n\le e(t)$, choosing nothing if there
is none. For each $m$, all but finitely many $t$ receive a choice
at a level at least $m$, since only finitely many have $e(t)<m$
and only finitely many fail the request at $m$.

First, at level $n$ ask for one point of $A_t$ of colour $n+1$
above height $n$ outside the separators indexed by $F_n$.
This is possible for all but finitely many $t$ by the preceding
argument. The set $L$ of chosen points is thin and has only finitely
many points of each colour. It meets each $S_a$ only finitely,
since every level at least $e(a)$ avoids $S_a$. It supplies the
intersections in requirement 2.

Second, at level $n$ ask for one point of $A_t$ of each colour
$k\le n$, all above height $n$, outside $L$ and outside the
separators indexed by $F_n$. Raise the height bound past the finitely
many points of $L$ of these colours and use the preceding argument
for each of the finitely many colours. The union $R$ of these
finite selections is thin and meets each $S_a$ only finitely, by
the same level bounds. For fixed $k,m$, levels at least $\max(k,m)$
supply the points for requirement 3 provided we keep $R$ out of
$S_i$.

*Completing the stage.* Put
$$
V=\bigcup_{t<i}\{q\in S_t:\text{the height of }q\text{ is at least }e(t)\}.
$$
Each $S_t\setminus V$ is finite. The set $V$ is thin since only
finitely many $t$ contribute below any fixed height. For each
$k\le n$ choose one point $(k,n,z)$ outside $V\cup R$. Such a
$z$ exists by thinness. The set $D$ of these points is thin and
has unbounded heights in every colour. Set
$$
A_i=L\cup D,\qquad S_i=(V\setminus R)\cup A_i.
$$
Then $S_i$ is thin and misses $R$. Each earlier $S_t$ loses only
finitely many points on passing to $V$ and only finitely many more
on deleting $R$. It meets $L$ in a finite set and meets $D$ only
outside $V$. This proves requirement 1, and the two selections
give requirements 2 and 3. The construction also works with no
earlier indices.

*Passing to the natural numbers.* By transfinite recursion we obtain
all the pairs. Each $A_i$ is infinite. For $j<i$ the intersection
$A_j\cap A_i$ lies in $S_j\cap A_i$, which is finite.
Requirement 1 and $A_j\subseteq S_j$ give the required separation
of the initial segments. Transfer the sets along a bijection
$Q\to\mathbb N$. For a finite set of natural numbers, bound the
heights of its preimage. Requirement 2 gives the Luzin condition
outside that finite set. $\blacksquare$
