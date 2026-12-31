---
name: 'Two families of tests for incompatible $\alpha_4$ selections when $\mathfrak b=\mathfrak c$'
kind: general
concerns:
  properties: [alpha-4, sequential]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Crossed.exists_pair
---
## Statement

Assume the [bounding number](bounding-dominating-splitting-numbers.md) $\mathfrak b$ equals the continuum $\mathfrak c$. There are two
families $\mathcal J_0,\mathcal J_1$ of subsets of
$D=\mathbb N\times\mathbb N$ with the following properties. Call $A$
*admissible on side $i$* if it meets every member of $\mathcal J_i$
in only finitely many points. A set is *row-finite* if it meets each
$R_n=\{n\}\times\mathbb N$ in a finite set.

1. Each row $R_n$ is admissible on both sides.
2. On either side, every sequence of infinite admissible sets $S_n$
   has an infinite admissible subset of $\bigcup_n S_n$ meeting
   infinitely many $S_n$.
3. Any row-finite set admissible on both sides is finite.
4. There is a row-finite set $E$ with $(0,0)\notin E$ such that
   $E\cap U_0\cap U_1\ne\varnothing$ whenever each $U_i$ contains
   all but finitely many points of every set admissible on side $i$.

## Proof

Partition the column $E=\mathbb N\times\{1\}$ into infinite blocks
$P_n$. We shall build two collections $\mathcal F_0,\mathcal F_1$
of row-finite sets meeting each $P_n$ in a finite set. Each member
of one collection will meet each member of the other in only
finitely many points.

*Construction.* Enumerate all pairs $(i,(S_n)_n)$, with
$i\in\{0,1\}$ and $S_n\subseteq D$, in order type the initial
ordinal of cardinality $\mathfrak c$. Start both collections empty.
At the stage for a pair, let $\mathcal H$ consist of the sets already
put into $\mathcal F_{1-i}$. On side $0$ put $T_n=S_n$. On side $1$
put $T_n=S_n\setminus\bigcup_{k<n}P_k$. Do nothing if some $T_n$ is
finite or some $S_n$ meets a member of $\mathcal H$ infinitely.

Otherwise assign distinct natural number codes to the points of $D$.
For each $H\in\mathcal H$ let $f_H(n)$ bound the codes of the points
of $S_n\cap H$. Since $|\mathcal H|<\mathfrak c=\mathfrak b$, one
function $g$ eventually dominates every $f_H$. Choose distinct points
$z_n\in T_n$ with codes greater than $g(n)$, avoiding the finitely
many earlier choices at each step.

The set $B=\{z_n:n\in\mathbb N\}$ meets each $H\in\mathcal H$ in
a finite set. Put $B$ into $\mathcal F_i$ if it meets each row
and each block in only finitely many points. Otherwise some row
or block contains infinitely many $z_n$. The block case can arise
only on side $0$, since on side $1$ the point $z_n$ misses $P_k$
for $n>k$. This completes the recursion.

*Tests.* Let $\mathcal J_i$ consist of all row-finite sets meeting
each member of $\mathcal F_i$ in a finite set, with the additional
requirement on side $0$ that they meet each block in a finite set.
Thus each row and each member of $\mathcal F_i$ is admissible on
side $i$. Each block is admissible on side $0$ and is a test on
side $1$. Moreover $\mathcal F_{1-i}\subseteq\mathcal J_i$.

If the $S_n$ are infinite and admissible on side $i$, then the
$T_n$ are infinite, since on side $1$ each $S_n$ meets each block
in a finite set. At their stage the $S_n$ met every member of
$\mathcal H$ in a finite set. The construction therefore gave an
admissible $B$ or an infinite subset of $B$ in a single row or
an admissible block. These choices all meet infinitely many $S_n$
since the $z_n$ are distinct.

A row-finite set $A$ admissible on side $0$ meets every member of
$\mathcal F_1$ in a finite set, so $A\in\mathcal J_1$. If $A$ is
admissible on side $1$ as well, $A\cap A$ is finite.

*The marked column.* Given $U_0,U_1$ as in the fourth condition,
consider the stage on side $1$ for $S_n=P_n\cap U_0$. These sets
are infinite since the blocks are admissible on side $0$. Here
$T_n=S_n$, and each $S_n$ meets each earlier member of $\mathcal F_0$
in a finite set by construction. We obtain a $B\subseteq E\cap U_0$
meeting each block once and each row at most once. Thus
$B\in\mathcal F_1$, and $U_1$ contains almost all of $B$.
$\blacksquare$
