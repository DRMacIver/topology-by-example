---
name: 'Disjoint blocks for simultaneous selections in two matrices'
kind: general
concerns:
  properties: [alpha-4, countable-strong-fan-tightness]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Crossed.Strong.choose_blocks
---
## Statement

Put $D=\mathbb N^2$, $o=(0,0)$ and $R_n=\{n\}\times\mathbb N$.
On each of two sides $b=0,1$ let $\mathcal F_b$ be a family of
subsets of $D$, called *supports*. Index both families by a common
set of cardinality less than the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$.

Consider tuples in $D^{\mathbb N\times\{0,1\}}$, with coordinate
$i=(k,b)$ on side $b$. Fix a target tuple $x$ and candidates $s_{nm}$,
$n,m\in\mathbb N$. A request at $i$ specifies a singleton in $D$ or
a support on the opposite side. A tuple $y$ meets the request for $C$
at $i$ if
\[
 y_i=x_i \qquad\text{or}\qquad x_i=o\ \text{ and }\ y_i\notin C.
\]
Assume that for every $n$ and every finite list of requests some
$s_{nm}$ meets them all.

Fix a pairing $(a,t)\mapsto\langle a,t\rangle$ enumerating $\mathbb N^2$
in order of increasing $\max(a,t)$. There exist candidates $y_j=s_{n_j m_j}$ with
$n_j$ strictly increasing, and pairwise disjoint sets $P_a\subseteq D$
meeting each $R_n$ and each support on either side finitely, with the
following properties.

1. Every singleton request is met for all sufficiently large $j$.
2. At each coordinate $i=(k,b)$ one of the following holds.
   * Some member of $\{\{x_i\}\}\cup\{R_n:n\in\mathbb N\}\cup\mathcal F_b$
     contains $(y_j)_i$ for all sufficiently large $j$.
   * For each $a$, $(y_{\langle a,t\rangle})_i\in P_a$ for all
     sufficiently large $t$.

The sets $P_a$ are used to build a
[matrix with incompatible diagonals](alpha-4-incompatible-strong-fan.md).

## Proof

On candidate indices $(n,m)$ choose an ultrafilter containing all
the tails $n\ge l$ and, for each request, the set of indices
meeting that request.
These sets have the finite intersection property by assumption.
Call coordinate $i$ *old* if some set in the first alternative of
condition 2 contains its value on a member of this ultrafilter.
Choose one such set $B_i$ at each old coordinate.

Call the remaining coordinates *new*. Fix a new coordinate and
a row or a support on either side. The value at this coordinate
avoids that set on a member of the ultrafilter.
Indeed, this follows immediately for rows and supports on its own
side. For a support on the opposite side, intersect the request for
this support with the requirement that the value differ from $x_i$.
The first condition holds by construction of the ultrafilter. The
second holds on a member of the ultrafilter since $\{x_i\}$ was
one of the sets tested in deciding whether $i$ was old.

We use the following consequence of the definition of $\mathfrak p$.
For fewer than $\mathfrak p$ requirements on a countable set,
suppose every finite list can be met. There is a sequence meeting
each requirement eventually. To see this, give each element infinitely
many copies, so finite intersections of the solution sets are infinite.
Enumerate an infinite pseudo-intersection without repetitions and
forget the copy indices.

Apply this observation to triples $(n,m,l)$. Require $n$ and $l$
to exceed each prescribed bound. On the finite set of coordinates
$(k,b)$ with $k\le l$ impose these requirements.

* Meet the request for each specified singleton at all these coordinates.
* At the old coordinates require membership in the chosen $B_i$.
* At all the new coordinates avoid each specified row or support on either side.

There are fewer than $\mathfrak p$ requirements since
[$\mathfrak p$ is uncountable](pseudo-intersection-number-le-bounding-number.md).
For a finite list,
first fix $l$ large enough and then intersect the finitely many
corresponding members of the ultrafilter to find $(n,m)$.

Along the resulting sequence, let $G_j$ be the finite set of
values at the new coordinates with $k\le l_j$. Each row and each
support eventually misses $G_j$. Thin so that $n_j$ increases
strictly and the $G_j$ are pairwise disjoint. This is possible since
each finite union of earlier $G_j$ is contained in finitely many
rows. Keep the notation for the thinned sequence.

Put $P_a=\bigcup_t G_{\langle a,t\rangle}$. The $P_a$ are disjoint
and meet every row and support in a finite set. Each new coordinate
eventually contributes to $G_j$ since $l_j\to\infty$, giving the
second alternative of condition 2. All the eventual requirements
at the old coordinates still hold, as do all the singleton requests.
$\blacksquare$
