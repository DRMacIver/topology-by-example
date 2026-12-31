---
name: A surjection onto $\beta\mathbb N$ near a cozero boundary point
kind: general
concerns:
  properties: [core-compact, f-space, contains-beta-nat]
status: lean
lean: TopologyByExample.FSpace.surjection_in_nhds_of_coreCompact
---
## Statement

Let $C$ be a cozero set of a [core-compact](../properties/core-compact.md)
[F-space](../properties/f-space.md) $X$ and
$x\in\overline C\setminus C$. For each neighbourhood $V$ of $x$
there is a closed subset $S$ of $X$ and a continuous map
$q\colon S\to\beta\mathbb N$ such that
$q[S\cap V]=\beta\mathbb N$.

## Proof

Write $C=\{f\ne0\}$ for a continuous real function $f$ on $X$.
Choose an open neighbourhood $U$ of $x$ with
$U\ll\operatorname{int}V$. On $U$ the function $|f|$ takes arbitrarily
small positive values. Choose strictly decreasing positive values $r_n$
in $|f|[U]$ and points $u_n\in U$ with $|f(u_n)|=r_{2n+1}$.

The intervals $(r_{2n+2},r_{2n})$ are disjoint. For any
$A\subseteq\mathbb N$, take the unions of these intervals over $A$
and its complement. Their inverse images under $|f|$ are disjoint
cozero sets, using distance to the respective closed complements.
The F-space property gives
$$
\overline{u[A]}\cap\overline{u[\mathbb N\setminus A]}=\varnothing.
$$

Put $S=\overline{u[\mathbb N]}$. For $z\in S$, the inverse images
under $u$ of neighbourhoods of $z$ extend to an ultrafilter $q(z)$
on $\mathbb N$. As in the
[compact subspace argument](f-space-cozero-compact-surjection.md),
$$
A\in q(z)\quad\Longleftrightarrow\quad
z\notin\overline{u[\mathbb N\setminus A]}.
$$
Indeed, membership of either side of the partition in $q(z)$ places
$z$ in the closure of the corresponding terms. These closures are
disjoint. This determines $q(z)$ uniquely and shows that the inverse
image of each basic clopen set of
[$\beta\mathbb N$](../spaces/stone-cech-naturals/index.md) is open in $S$.

For every ultrafilter $p$ on $\mathbb N$, its image under $u$
contains $U$. Since $U\ll\operatorname{int}V$, it has a
[limit in $\operatorname{int}V$](way-below-open-ultrafilter.md).
This limit $z$ lies in $S$ and satisfies $q(z)=p$. $\blacksquare$
