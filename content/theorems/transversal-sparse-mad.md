---
name: 'A maximal almost disjoint family whose finite unions miss a row after thinning'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Sparse.exists_mad
---
## Statement

Assume the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$ equals the continuum $\mathfrak c$.
There is a [maximal almost disjoint family](../glossary/almost-disjoint-family-and-tower.md)
$\mathcal A$ of infinite subsets of $D=\mathbb N^2$ containing all
the rows $R_i=\{i\}\times\mathbb N$ and satisfying the following
condition.

Given distinct $B_n\in\mathcal A$ for $n\in\mathbb N$ and infinite
$S_n\subseteq B_n$, there are infinite $W_n\subseteq S_n$ such that
for every finite $\mathcal C\subseteq\mathcal A$ some $n$ satisfies
$$
 W_n\cap\bigcup\mathcal C=\emptyset.
$$

## Proof

We build the family and choose the thinnings during the same
recursion. Fix pairwise disjoint blocks $P_m\subseteq\mathbb N$ of
size $m+1$. For each thinning $(W_n)$ that we record, the $W_n$
will be pairwise disjoint. We require every member of the family
to meet at most one $W_n$ with $n\in P_m$ for all sufficiently
large $m$. The threshold may depend on the member and the thinning.

*Ordering the choices.* Consider all infinite $Y\subseteq D$ and
all sequences $(S_n)$ of infinite subsets of $D$. There are
$\mathfrak c$ such objects, since a sequence can be coded by a
subset of $\mathbb N\times D$. List them along the initial ordinal
of cardinality $\mathfrak c$, repeating each cofinally often.
Indeed, pair each object with every ordinal below $\mathfrak c$
and enumerate these pairs bijectively. Each object then occurs
$\mathfrak c$ times, more than can fit in any proper initial segment.

Start with the $R_i$ and take unions at limit stages. Each stage
adds at most one member or records one thinning, so there are
fewer than $\mathfrak b$ of each at any stage. Here we use
[$\aleph_0<\mathfrak b$](bounding-number-bounds.md) and
$\mathfrak b=\mathfrak c$.

*Recording a thinning.* At the stage for $(S_n)$, suppose there are
distinct current members $B_n$ with $S_n\subseteq B_n$ for all $n$.
Otherwise do nothing. Choose points $u_{n,k}\in S_n$ for
$(n,k)\in\mathbb N^2$, all distinct, by taking a fresh point at
each step of an enumeration of the pairs.

For a current member $G$, all but at most one $S_n$ meet $G$ only
finitely, since $B_n\ne G$ except possibly once. Let $b_G(n)$
bound the indices $k$ with $u_{n,k}\in G$ whenever these indices
form a finite set, and put $b_G(n)=0$ otherwise. Choose one $g$
eventually dominating all the $b_G$. Record
$$
 W_n=\{u_{n,k}:k>g(n)\}.
$$
Each $G$ misses all but finitely many $W_n$, so it misses every
row of every sufficiently late block.

*Adding a member.* At the stage for $Y$, do nothing if $Y$ already
meets some member infinitely. Otherwise enumerate $Y$ without
repetitions as $(y_k)$. For each recorded thinning $W=(W_n)$ put
$$
 F_{W,m}=\left\{k:y_k\in\bigcup_{n\in P_m}W_n\right\}.
$$
For fixed $W$ these sets are pairwise disjoint. They are finite
because each $W_n$ is contained in a current member and $P_m$ is
finite. Apply the [simultaneous choice for finite sets](bounding-number-thin-blocks.md)
to get a strictly increasing $v$ whose range meets at most one
point of each sufficiently late $F_{W,m}$, for each $W$.
Add $\{y_{v(j)}:j\in\mathbb N\}$ to the family. It is almost
disjoint from every previous member, and in each sufficiently
late block of a given thinning it meets at most one row.

*Verification.* Each infinite $Y$ has infinite intersection with
some member by its own stage, giving maximality. Given $B_n,S_n$
as in the statement, the countably many $B_n$ have all appeared
by some stage, by [regularity of $\mathfrak b$](bounding-number-regular.md).
At a later occurrence of $(S_n)$ the construction records a
thinning. For finite $\mathcal C\subseteq\mathcal A$ take
$m\ge|\mathcal C|$ large enough that each member of $\mathcal C$
meets at most one row in the block $P_m$. The union then misses
at least one of its $m+1$ rows. $\blacksquare$
