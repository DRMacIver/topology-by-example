---
name: 'Disjoint coordinate tests at a regular cardinal'
kind: general
concerns: {properties: [admits-topological-group-structure]}
status: lean
lean: TopologyByExample.SigmaGroup.pool
---
## Statement

Let $G$ be a [topological group](../properties/admits-topological-group-structure.md).
Suppose that there are open neighbourhoods $Q(i,n)$ of the identity,
$i\in I$ and $n\in\mathbb N$, whose finite intersections with at most
one test per coordinate $i$ form a local base. Assume that for each $x\in G$ there is a countable set
$L(x)\subseteq I$ such that $x\in Q(i,n)$ whenever $i\notin L(x)$.

For every identity neighbourhood $P$ one can fix open symmetric
identity neighbourhoods $E_n(P)$ with
$$
E_0(P)^2\subseteq P,\qquad E_{n+1}(P)^2\subseteq E_n(P),
$$
so that the following assertion holds simultaneously for all
choices of the parameters below.

Let $\lambda$ be an uncountable regular cardinal no greater than the
least size of a local base at the identity. Let $(U_j)_{j\in J}$ be
identity neighbourhoods and $C\subseteq J$ with $|C|\le\lambda$.

There is a set $S\subseteq I$ of size at most $\lambda$ with the
following property. For any $H\subseteq I$ of size less than $\lambda$
there are an open identity neighbourhood $P$, open sets $A_j$ in
$G$ and pairwise disjoint sets $S_j\subseteq S\setminus H$,
$j\in J$, such that

* $x\in A_j$ implies $S_j\cap L(x)\ne\varnothing$,
* for every $x\in P$, $j\in C$ and $n$ with $xE_n(P)\subseteq P$,
  the set $x(U_j\cap E_n(P))$ meets $A_j$.

In particular, each point belongs to $A_j$ for only countably many
$j$, and $xU_j$ meets $A_j$ whenever $x\in E_0(P)$ and $j\in C$.

## Proof

*Prepare the tests before knowing $P$.* Fix the neighbourhoods
$E_n(P)$ by continuity of multiplication and inversion before making
any further choices. Give the elements of $C$
distinct ranks below $\lambda$. Recursively choose neighbourhoods
$V_\alpha$ for $\alpha<\lambda$, each a conjunction of tests on a
finite set $F_\alpha$ of coordinates, one test per coordinate.
At stage $\alpha$ list all neighbourhoods
$$
U_j\cap E_n(P')
$$
where $j\in C$ has rank below $\alpha$, $n\in\mathbb N$ and $P'$ is
a conjunction of any subset of the tests defining a single
$V_\beta$ with $\beta<\alpha$.

The list has size at most $\max(\aleph_0,|\alpha|)<\lambda$.
It cannot be a local base, even after taking interiors. Thus some
identity neighbourhood $R_\alpha$ contains no member of the list.
Take a closed symmetric identity neighbourhood $D$ with
$D^2\subseteq R_\alpha$. For example, take a symmetric open $T$ with
$T^4\subseteq R_\alpha$ and use $\overline T\subseteq T^2$, since
$zT$ meets $T$ for $z\in\overline T$. Choose $V_\alpha\subseteq D$.
For any $x\in V_\alpha$ and $y\notin R_\alpha$ we then have
$xy\notin\overline{V_\alpha}$, since $x^{-1}\overline{V_\alpha}$
lies in $D^2$.

*Find the common tests.* By the
[$\Delta$-system lemma](finite-delta-system.md), on a set of
$\lambda$ indices the $F_\alpha$ have a common root $F$ and pairwise
disjoint remainders $D_\alpha=F_\alpha\setminus F$.
There are only countably many choices of the tests on $F$.
By regularity we may retain $\lambda$ indices using the same tests
there. Let $P$ be their conjunction and fix one retained index $\beta$.
At all retained indices $\alpha>\beta$ the list used at stage
$\alpha$ includes $U_j\cap E_n(P)$ for every $j\in C$ of rank
below $\alpha$ and every $n$.

*Assign disjoint coordinates.* Put $S=\bigcup_\alpha D_\alpha$ over
the retained indices. Given $H$ as in the statement, discard every
index whose remainder meets $H$. Fewer than $\lambda$ are lost since
the remainders are disjoint. Assign each $j\in C$ a set $T_j$ of
$\lambda$ remaining indices, without reuse, using
$|C\times\lambda|\le\lambda$. Put
$$
S_j=\bigcup_{\alpha\in T_j}D_\alpha,\qquad
A_j=\bigcup_{\alpha\in T_j}(P\setminus\overline{V_\alpha}),
$$
and use empty sets for $j\notin C$. If $x\in P$ and $D_\alpha$
misses $L(x)$ then $x\in V_\alpha$. This proves the first assertion.

*Reach the open sets.* Suppose $x\in P$, $j\in C$ and
$xE_n(P)\subseteq P$. Pick $\alpha\in T_j$ above both $\beta$ and
the rank of $j$ with $D_\alpha$ disjoint from $L(x)$. This last
condition rules out only countably many indices. Then $x\in V_\alpha$.
Choose $y\in U_j\cap E_n(P)$ outside $R_\alpha$. Now
$xy\in P\setminus\overline{V_\alpha}\subseteq A_j$.
Finally, $x\in E_0(P)$ ensures $xE_0(P)\subseteq P$. $\blacksquare$
