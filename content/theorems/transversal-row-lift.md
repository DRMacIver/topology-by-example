---
name: Lifting infinite intersections and cofinite parts of converging rows
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Rows.lift_inducing
---
## Statement

A set *converges* to a point if each neighbourhood of the point
contains all but finitely many members of the set. A map $f:X\to Y$
*induces the topology* of $X$ if the open sets in $X$ are exactly the
preimages of open sets in $Y$.

Suppose $f$ induces the topology of $X$. Let $(S_i)_{i\in\mathbb N}$
be countably infinite subsets of $X$ converging to $x$, and let
$A\subseteq Y$ converge to $f(x)$. There is a single set $B\subseteq X$
converging to $x$ such that for every $i$,
$$
\begin{aligned}
 f[S_i]\setminus A\text{ finite}
   &\ \Longrightarrow\ S_i\setminus B\text{ finite},\\
 f[S_i]\cap A\text{ infinite}
   &\ \Longrightarrow\ S_i\cap B\text{ infinite}.
\end{aligned}
$$

## Proof

Let $K$ be the intersection of the neighbourhoods of $f(x)$. Every
neighbourhood of $x$ contains $f^{-1}(K)$. For each $z\notin K$,
some neighbourhood of $f(x)$ omits $z$. Its preimage shows that
each $S_i$ meets $f^{-1}\{z\}$ in only finitely many points.

The union of the images is countable. Choose an injection
$p:\bigcup_i f[S_i]\to\mathbb N$ and put
$$
 B=f^{-1}(K)\cup
   \bigcup_i\{u\in S_i:f(u)\in A,\ i\le p(f(u))\}.
$$
Given a neighbourhood $U$ of $x$, choose a neighbourhood $V$ of
$f(x)$ with $f^{-1}(V)\subseteq U$. Each point of $B\setminus U$
maps to one of the finitely many $z\in A\setminus V$. For such a
$z$ in the domain of $p$, only rows with $i\le p(z)$ contributed
points over $z$. Each of these finitely many rows has only finitely
many points outside $U$. Thus $B$ converges to $x$.

Fix $i$. Only finitely many values have code below $i$. If
$f[S_i]\setminus A$ is finite, then $f[S_i\setminus B]$ is finite
as well, since it lies in the union of $f[S_i]\setminus A$ with
the values of code below $i$. It is disjoint from $K$, so each
of these fibres contributes only finitely many points to $S_i$.
If $f[S_i]\cap A$ is infinite, infinitely many of its values have
code at least $i$. Each has a preimage in $S_i\cap B$. $\blacksquare$
