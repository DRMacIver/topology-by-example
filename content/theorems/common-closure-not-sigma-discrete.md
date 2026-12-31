---
name: 'An uncountable space with the common closure condition over a Polish space is not $\sigma$-discrete'
kind: general
concerns:
  properties: [sigma-discrete, polish]
status: lean
lean: TopologyByExample.BoundaryGerms.Coordinates.not_sigma_discrete
---
## Statement

Let $e:X\to Y$ be a continuous injection into a
[Polish](../properties/polish.md) space. Suppose $e$ satisfies the
[common closure condition](common-closure-countable-intersections.md).
If $X$ is uncountable, then it is not
[$\sigma$-discrete](../properties/sigma-discrete.md).

## Proof

**Reduction to a dense range.** The uncountable subspace $e[X]$
is second countable, so it contains a nonempty perfect subset
in its own topology. Its closure $P$ in $Y$ has no isolated
points. Restrict to $e^{-1}[P]\to P$. This has dense range.
The common closure condition persists, since relative common
closure points in $P$ remain common closure points in $Y$, and
$e^{-1}[P]$ is closed. A countable discrete cover would persist
as well. Thus we may assume that $Y$ is a nonempty Polish space
without isolated points and $e[X]$ is dense.

**Choosing a closed set of possible limits.** Suppose $X$ is
covered by discrete sets $D_n$. Write $F_n=\overline{e[D_n]}$.
The complement of the union of the boundaries of the $F_n$ is
a dense $G_\delta$ set $W$. It is uncountable by the Baire
category theorem, since singletons are nowhere dense too.
As $W$ is Polish, it contains a compact uncountable set $K$
by the perfect set theorem. In particular
$K\cap F_n\subseteq\operatorname{int}F_n$ for every $n$.

**Testing each row.** Choose countable $A_n\subseteq D_n$ with
$e[A_n]$ dense in $F_n$, and put
$$
R_n=A_n\cup e^{-1}[Y\setminus F_n].
$$
Each $e[R_n]$ is dense in $Y$ and stays dense on deleting
any one point. List a sequence $(a_j)$ containing all points
of all the $A_n$. Apply
[localisation](common-closure-localisation.md) to the countably
many sets $R_n\setminus\{a_j\}$. Their closures in $X$ have
a common point $x$ with $e(x)\in K$.

Take $i$ with $x\in D_i$. Then $e(x)\in\operatorname{int}F_i$.
Intersect a neighbourhood isolating $x$ in $D_i$ with the
preimage of $\operatorname{int}F_i$. This neighbourhood meets
$R_i$ only possibly at $x$, and even there only if $x\in A_i$.
It must therefore miss some $R_i\setminus\{a_j\}$, a contradiction.
$\blacksquare$
