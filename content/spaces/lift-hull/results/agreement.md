---
name: Agreement on every split of a generator
order: 9
status: lean
lean: TopologyByExample.LiftHull.eventual_agreement
---
## Statement

Suppose $x_n\to z$ and $A$ belongs to the chosen family. For all
sufficiently large $n$ with $x_n\in H(A)$, simultaneously for all
$B\subseteq A$,
$$
 z\in H(B)\quad\Longrightarrow\quad x_n\in H(B).
$$

## Proof

Each $H(B)$ is closed since $B$ is finite or a generator. Suppose
there are arbitrarily late failures. Inductively choose increasing
indices $n_i$ and disjoint sets $P_i\subseteq A$ such that
$x_{n_i}\in H(P_i)$ and $z\notin H(P_i)$.

Let $C$ be the finite union of the sets chosen so far. Then
$H(C)$ is the [union of their hulls](common-descendants.md), so it is
closed and misses $z$. Choose the next failure late enough that its
term lies outside $H(C)$. It belongs to $H(A)$ and misses $H(B)$ for
some $B$ whose hull contains $z$. Put $P_i=A\setminus(C\cup B)$.
The union rule places the chosen term in $H(P_i)$, and
[disjointness of hulls](disjoint-hulls.md) excludes $z$.

The unions of the even and odd $P_i$ are disjoint. Their closed hulls
are disjoint too, but each contains infinitely many terms and hence
contains $z$. $\blacksquare$
