---
name: 'An exact criterion for Polish families of converging sets under $\alpha_4$'
kind: general
concerns:
  properties: [alpha-1, alpha-4, polish]
status: lean
lean: TopologyByExample.Alpha.Control.positive_control_iff
---
## Statement

Let $x$ be a point of a space $X$ and $D\subseteq X$.
A set *converges* to $x$ if every neighbourhood of $x$ misses only
finitely many of its points. Selection at $x$ on $D$ means that
all input rows are required to lie in $D$.

The following are equivalent.

1. [$\alpha_4$](../properties/alpha-4.md) holds at $x$ on $D$.
   There is a family $(C_p)_{p\in P}$ of subsets of $X$ converging
   to $x$, with $P$ [Polish](../properties/polish.md), such that
   $\{p:z\in C_p\}$ is open for each $z\in D$ and each countable
   converging subset of $D$ lies in some $C_p$.
2. There are pairwise disjoint countable sets $E_n\subseteq D$
   for $n\in\mathbb N$ such that a subset of $D$ converges to $x$
   exactly when it meets every $E_n$ finitely.
3. [$\alpha_1$](../properties/alpha-1.md) holds at $x$ on $D$.
   There is a family $(C_g)_{g\in\mathbb N^{\mathbb N}}$ of subsets
   of $D$ converging to $x$, indexed by
   [Baire space](../spaces/baire-space/index.md), such that
   $\{g:z\in C_g\}$ is [clopen](../glossary/clopen-set.md) for
   each $z\in D$ and every converging subset of $D$ lies in some $C_g$.

There is no countability restriction on $D$.

## Proof

*From 1 to 2.* The
[positive family theorem](alpha-four-positive-control.md)
gives a sequence of tests for convergence. Intersect each test with $D$.
Fix a countable dense $Q\subseteq P$. Every $z\in D$ belongs to
some $C_p$ by considering the singleton $\{z\}$. Open membership
therefore gives $D\subseteq\bigcup_{q\in Q}C_q$.
Each test meets every $C_q\cap D$ finitely, so is countable.
Remove from each test all earlier ones. This preserves the criterion,
since each original test is covered by finitely many new ones.

*From 2 to 3.* Delete $E_0,\ldots,E_n$ from row $n$ and take the
union of the remainders. Each row loses finitely many points.
Only rows earlier than $n$ contribute points of $E_n$, so the
union converges. This proves $\alpha_1$ at $x$ on $D$.

Choose an injection $e:\bigcup_n E_n\to\mathbb N$. For
$g\in\mathbb N^{\mathbb N}$ set
$$
 C_g=\left(D\setminus\bigcup_n E_n\right)
       \cup\bigcup_n\{z\in E_n:e(z)<g(n)\}.
$$
Every $C_g$ meets each $E_n$ finitely and hence converges.
For a fixed $z\in D$ membership is either automatic or determined
by one coordinate of $g$, so its parameter set is clopen.
Given any converging $A\subseteq D$, choose $g(n)$ larger than
the finitely many values of $e$ on $A\cap E_n$. Then $A\subseteq C_g$.

*From 3 to 1.* A set containing all but finitely many points of
every infinite row meets every row. The stronger parametrisation
in 3 directly supplies the one in 1. $\blacksquare$
