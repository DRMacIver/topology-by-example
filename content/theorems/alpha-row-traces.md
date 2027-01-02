---
name: 'Countable traces give $\operatorname{non}^*\le\aleph_1$ on positive restrictions of cofinite row ideals'
kind: general
concerns:
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.tests_on_rows
---
## Statement

Assume the first two clauses of the
[Cohen trace hypothesis](../axioms/cohen-row-traces.md), namely
the assertion on countable traces and $\mathfrak c=\aleph_2$.
Let $B$ be the [cofinite ideal of a converging array](alpha-triple-tails.md),
with overlaps allowed.

For every $I\notin B$ there is a family $\mathcal Z$ of at most
$\aleph_1$ infinite subsets of $I$ such that every $E\in B$ meets
some $Z\in\mathcal Z$ finitely. In other words,
[$\operatorname{non}^*(B\restriction I)$](alpha-row-nonstar.md)
is at most $\aleph_1$.

## Proof

Suppose no such family exists. Write $B=\mathcal B(F)$ by the
[restriction criterion](alpha-row-restrictions.md). We construct
an eventual bound for $F$ on $I$.

*Partial bounds.* List the subsets of $\mathbb N$ as
$(Z_\xi)_{\xi<\omega_2}$. For each $\xi$ choose $E_\xi\in B$
meeting every infinite $Z_\eta\subseteq I$ with $\eta<\xi$ in
infinitely many points. This is possible since there are at most
$\aleph_1$ earlier sets. Choose $g_\xi$ bounding $F$ eventually
on $E_\xi$ and put
$$
 x_\xi(n)=
 \begin{cases}
  g_\xi(n)+1 & n\in E_\xi,\\
  0 & n\notin E_\xi.
 \end{cases}
$$
For every [cofinal](../glossary/ordinal-and-cofinality.md)
$D\subseteq\omega_2$, the union $\bigcup_{\xi\in D} E_\xi$
covers all but finitely many points of $I$. Otherwise the omitted
set appears as some $Z_\eta$, and for $\xi\in D$ above $\eta$
the set $E_\xi$ must meet it.

*One bound.* Apply the [closed cover formulation of traces](cohen-closed-covers.md)
to $(x_\xi)$ in [Baire space](../spaces/baire-space/index.md),
whose finite prefixes give a countable base. This gives cofinal
sets $D_m$ for $m\in\mathbb N$. For each $m,n$ let $a_m(n)$ be
one nonzero value $x_\xi(n)$ with $\xi\in D_m$ if available,
and zero otherwise. Thus $a_m$ is positive on almost all of $I$.
Put $g(n)=\max_{m\le n}a_m(n)$.

Fix $f\in F$. The sets
$$
 C_j=\{z\in\mathbb N^{\mathbb N}\mid
 \forall n\ge j,\ z(n)=0\text{ or }f(n)<z(n)\}
$$
are closed by the coordinate conditions and cover all the $x_\xi$
by eventual boundedness on $E_\xi$. Hence some $C_j$ contains
$x_\xi$ for every $\xi$ in one $D_m$. For all sufficiently large
$n\in I$ we now have $f(n)<a_m(n)\le g(n)$. The same $g$ works for
each $f$, contrary to $I\notin\mathcal B(F)$. $\blacksquare$
