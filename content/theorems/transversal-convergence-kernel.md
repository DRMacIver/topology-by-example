---
name: 'Finite deletions turn tests for convergence into sets missing a neighbourhood'
kind: general
concerns:
  properties: [frechet-urysohn, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.test_iff_finite_deletion
---
## Statement

Fix $x$ in a [Fréchet–Urysohn space](../properties/frechet-urysohn.md)
$X$. A set *converges* to $x$ if every neighbourhood of $x$ contains
all but finitely many points of the set. Write
$$
 \mathcal C_x=\{A\subseteq X\mid A\text{ converges to }x\},
 \qquad
 \mathcal J_x=\{B\subseteq X\mid x\notin\overline B\}.
$$
Thus $\mathcal J_x$ consists of the sets missing some neighbourhood
of $x$.

A set $B\subseteq X$ meets every set converging to $x$ finitely if
and only if deleting finitely many points from $B$ leaves a set
in $\mathcal J_x$. In [orthogonal notation](transversal-orthogonal-ideal.md),
$$
 B\in\mathcal C_x^\perp
 \quad\Longleftrightarrow\quad
 B\setminus F\in\mathcal J_x\text{ for some finite }F\subseteq X.
$$

## Proof

*The finite deletion suffices.* If $B\setminus F$ misses a
neighbourhood $U$ of $x$, every $A\in\mathcal C_x$ satisfies
$B\cap A\subseteq F\cup(A\setminus U)$, a finite set.

*Finding the points to delete.* Let $L_x$ be the intersection of
all neighbourhoods of $x$. This is the *kernel* of the neighbourhood
filter. Since $L_x\in\mathcal C_x$, a set $B\in\mathcal C_x^\perp$
meets $L_x$ in only finitely many points.

If $x\in\overline{B\setminus L_x}$, the Fréchet–Urysohn property
gives a sequence in $B\setminus L_x$ converging to $x$. Its range
is infinite. Indeed, each point outside $L_x$ can be omitted by a
neighbourhood of $x$, and finitely many such neighbourhoods have
a neighbourhood as intersection. A finite range would therefore
miss some neighbourhood of $x$.

The range converges to $x$ as a set and lies in $B$, contradicting
$B\in\mathcal C_x^\perp$. Thus deleting $B\cap L_x$ suffices.
$\blacksquare$

## Two exact identities

In every space $\mathcal C_x=\mathcal J_x^\perp$, since the
complements of neighbourhoods of $x$ are precisely the members of
$\mathcal J_x$. In particular $\mathcal C_x=\mathcal C_x^{\perp\perp}$,
since taking three orthogonals has the same effect as taking one.
Indeed every family lies in its double orthogonal by symmetry.
Applying this to $\mathcal J_x^\perp$ gives one inclusion, and
taking orthogonals of $\mathcal J_x\subseteq\mathcal J_x^{\perp\perp}$
reverses the inclusion and gives the other.

In the Fréchet–Urysohn case the proof also gives
$$
 \mathcal J_x=\{B\in\mathcal C_x^\perp\mid B\cap L_x=\emptyset\}.
$$
Indeed every set missing a neighbourhood misses $L_x$, and the
deletion in the proof removes nothing from a set disjoint from
$L_x$. $\blacksquare$
