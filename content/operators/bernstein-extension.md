---
name: Bernstein extension
arity: 2
lean: TopologyByExample.BernsteinExtension {arg1} {arg2}
notation: '\mathcal{B}({arg1},{arg2})'
phrase: the Bernstein extension of {arg1} by {arg2}
---
## Definition

*Codes.* Let $\mathcal C=\{0,1\}^{\mathbb N}$ with the product topology. Fix an injection $r\colon\omega_1\to\mathcal C$
and pairwise disjoint sets $P_*$ and $P_c$ ($c\in\mathcal C$) in $\mathcal C\setminus r(\omega_1)$ such that each of them meets
every uncountable closed subset of $\mathcal C$. These exist. There are at most $\mathfrak c$ uncountable closed sets
$F\subseteq\mathcal C$, and each of them has $\mathfrak c$ points. So a recursion of length $\mathfrak c$ chooses distinct points
$p(F,t)\in F$ and $r(\alpha)\in\mathcal C$ for all such $F$, all $t\in\mathcal C\cup\{*\}$ and all $\alpha<\omega_1$. Let $P_t$ be
the set of all $p(F,t)$.

*Small sets.* A set $S\subseteq\omega_1$ is *small for* $t\in\mathcal C\cup\{*\}$ if $\overline{r(S)}\cap P_t=\varnothing$. Finite
sets are small for every $t$, and subsets and finite unions of sets small for $t$ are small for $t$. A set that is small for some
$t$ is countable, since the closed set $\overline{r(S)}$ misses $P_t$ and is therefore countable.

*The space.* Let $X$ and $N$ be spaces. If $X$ has at most $\mathfrak c$ points, fix an injection $f\colon X\to\mathcal C$.
Otherwise let $f\colon X\to\mathcal C$ be constant. The points of the **Bernstein extension** $\mathcal B(X,N)$ are the points of
$X$ and the points of pairwise disjoint copies of $N$, namely

- a copy $N_{x,n}$ for all $x\in X$ and $n\in\mathbb N$, called a *private* copy of $x$, and
- a copy $N_\alpha$ for each $\alpha<\omega_1$, called a *shared* copy.

A set $U$ *misses* a copy if it does not contain the whole copy. A set $U\subseteq\mathcal B(X,N)$ is open if its traces on $X$
and on all copies are open and every $x\in U\cap X$ satisfies the following two conditions.

1. Some neighbourhood $W$ of $x$ in $X$ has the property that $U$ misses only finitely many of the copies $N_{y,n}$ with $y\in W$
   and $n\in\mathbb N$.
2. The set of all $\alpha<\omega_1$ for which $U$ misses $N_\alpha$ is small for $f(x)$.

The intersection $U\cap V$ misses exactly the copies missed by $U$ or by $V$, and a union misses only copies missed by each of its
members. So these sets form a topology.

## Notes

*Subspaces.* For an open set $W\subseteq X$, the union of $W$, all private copies of points of $W$ and all shared copies is open.
So $X$ carries its original topology. Every union of copies is open, and hence $X$ is closed. The complement of a single copy is
open as well. So each copy is a clopen subspace homeomorphic to $N$. If $N$ has a point $p$, the map fixing one copy and sending
all other points to $p$ in this copy is a retraction.

*Neighbourhoods of points of $X$.* An open set that contains a point of $X$ contains $N_\alpha$ for all but countably many
$\alpha$, since small sets are countable.

*Convergence of codes.* Let $\alpha_0,\alpha_1,\dots<\omega_1$ and suppose that $r(\alpha_n)\to y$ in $\mathcal C$. If
$y\notin P_t$, then $\{\alpha_n:n\in\mathbb N\}$ is small for $t$, because the closure of the set of codes adds at most the point
$y$. If $y\in P_t$ and $S$ is small for $t$, then $\alpha_n\notin S$ for all large $n$. In particular each value occurs only
finitely often among the $\alpha_n$ when $y$ lies in some $P_t$.

*Compact sets.* Let $K\subseteq\mathcal B(X,N)$ be compact.

- **(A)** Let $E\subseteq X$ be disjoint from $K$, and let $\mathcal J$ be a set of copies such that $E\cup\bigcup\mathcal J$ is
  closed. Then $K$ meets only finitely many members of $\mathcal J$. Indeed, the complement of $E\cup\bigcup\mathcal J$ and the
  members of $\mathcal J$ are open and cover $K$, and the members of $\mathcal J$ are disjoint from each other and from this
  complement.
- **(B)** Let $X$ be $T_1$ with at most $\mathfrak c$ points. Suppose that $r(\alpha_n)\to y$, that infinitely many ordinals occur
  among the $\alpha_n$, and that $K$ meets each $N_{\alpha_n}$. Then $y\in P_{f(x)}$ for some $x\in K\cap X$. To see this, let $E$
  be the set of all $x\in X$ with $y\in P_{f(x)}$. It has at most one point, since $f$ is injective, so it is closed in $X$. For
  $x\in X\setminus E$ the set $\{\alpha_n:n\in\mathbb N\}$ is small for $f(x)$. So $E\cup\bigcup_nN_{\alpha_n}$ is closed, and
  $K\cap E\ne\varnothing$ by (A).
- **(C)** Let $A\subseteq X$ be a set such that $K$ meets a private copy of each point of $A$. Then $(K\cap X)\cup A$ is compact.
  Indeed, let open subsets $U_i$ of $X$ cover this set. Let $\tilde U_i$ be the union of $U_i$, the private copies of its points
  and all shared copies. The sets $\tilde U_i$ together with the union of all shared copies and all private copies of
  points outside $A$ form an open cover of $K$. If finitely many of these sets cover $K$, then the corresponding sets $U_i$ cover
  $(K\cap X)\cup A$.
- **(D)** Let $X$ be $T_1$, and let $x\in X\setminus K$. Then $K$ meets only finitely many private copies of $x$, by (A) with
  $E=\{x\}$. If $X$ has at most $\mathfrak c$ points, the set of all $\alpha$ for which $K$ meets $N_\alpha$ is small for $f(x)$.
  Otherwise some $y\in P_{f(x)}$ is the limit of codes $r(\alpha_n)$ of such ordinals. Each value occurs only finitely often
  among the $\alpha_n$, so infinitely many ordinals occur. Then $y\in P_{f(x')}$ for some
  $x'\in K\cap X$ by (B), and $x'=x$ since the sets $P_c$ are disjoint and $f$ is injective.
