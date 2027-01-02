---
name: 'Prescribing three row ideals by tests on partial graphs'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.SmallTests.display
---
## Statement

Let $B\subseteq H\subseteq T$ be [ideals](transversal-single-ideal.md)
on $\mathbb N$ containing the finite sets, possibly full. Suppose
each $f:\mathbb N\to\mathbb N$ is assigned a family $\mathcal G_f$
of subsets of $\mathbb N$ with
$$
 |\mathcal G_f|<\mathfrak b,\qquad
 \mathcal G_f^{\perp\perp}\subseteq B,
$$
where $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md).
Suppose also that for each $E\in B$ there exists $g:\mathbb N\to\mathbb N$
such that for every $f$,
$$
 \{n\in E\mid g(n)<f(n)\}\in\mathcal G_f^{\perp\perp}.
$$

Then some countable Hausdorff [almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space
[displays $(B,H,T)$](alpha-triple-tests.md) at its nonisolated point.

## Proof

*Positions and graphs.* Use the [choice criterion](alpha-row-choices.md).
In row $n$, use the subsets of $\{i\mid i<n\}$ as labels and
number the following positions by $\mathbb N$.

* Each label occurs at one reserved position and infinitely many
  unreserved positions.
* Leave infinitely many positions blank.

For $Q\in H$ let $M_Q$ consist, in each row $n\in Q$, of all
unreserved positions labelled $Q\restriction n$, the elements
of $Q$ below $n$. For $Q\in T$ let $P_Q$ take the one reserved
position with that label on each row $n\in Q$. These sets are
empty on the other rows.

For every function $f$ forbid its graph on every $Z\in\mathcal G_f^\perp$
for which that graph meets each $M_Q$ and each $P_Q$ finitely.
Here the graph takes position $f(n)$ for $n\in Z$ and is undefined
elsewhere. Choices must meet every forbidden graph finitely.

*Attaining the three ideals.* For $E\in B$ use the positions
strictly above $g(n)$ in each row $n\in E$ and none elsewhere.
These choices meet a forbidden graph on $Z$ only where
$g(n)<f(n)$ in $E\cap Z$, a finite set by double orthogonality.
For $H$ and $T$ the respective witnesses $M_Q$ and $P_Q$ avoid
all forbidden graphs by construction.

*Excluding extra cofinite choices.* Suppose avoiding choices are
cofinite on $E\notin B$. Choose a blank position $f(n)$ among
them for each $n\in E$ and extend $f$ arbitrarily. Since
$E\notin\mathcal G_f^{\perp\perp}$, it contains an infinite
$Z\in\mathcal G_f^\perp$. The graph on $Z$ misses all designated
sets and is forbidden, a contradiction.

*Excluding extra infinite intersections and hits.* If avoiding
choices are infinite on $E\notin H$, choose an unreserved position
$f(n)$ among them for each $n\in E$, possible since there are
only finitely many reserved positions per row. Extend $f$ to
all rows. Let $c_n$ be its label in row $n$, using the empty
set for a blank. Apply [avoidance of initial segments](alpha-row-branches.md)
to $\mathcal G_f,H,E$ and these labels. On the resulting infinite
$Z\subseteq E$ in $\mathcal G_f^\perp$ the graph meets each
$M_Q$ finitely and misses every $P_Q$, again a contradiction.

For single hits on $E\notin T$, pick any one chosen position
per required row and use the same argument with $T$. Now the
graph meets both types of designated sets finitely since
$H\subseteq T$. This excludes all extra hits. $\blacksquare$

## The finite-set ideal in the first coordinate

If $B=\mathcal I^{\perp\perp}$ for $|\mathcal I|<\mathfrak b$,
put $\mathcal G_f=\mathcal I$ for all $f$. The zero function
works as $g$, since the exceptional sets are subsets of $E$.
In particular **every** pair $H\subseteq T$ of ideals as above
occurs with $B=\mathrm{Fin}$, by taking $\mathcal I=\varnothing$.
Its orthogonal is the full power set, whose orthogonal consists
of the finite sets.

The proof also applies when $B=B^{\perp\perp}$ and for each
sequence of infinite members of $B^\perp$ there is a member of
$B^\perp$ meeting infinitely many terms. Indeed, set $\mathcal G_f=B$.
The size bound was used only for avoidance of initial segments,
where this selection hypothesis suffices. $\blacksquare$

For $\mathfrak b=\mathfrak d$ this works for the
[hull of any family of size at most $\mathfrak b$](alpha-hitting-display-hull.md).

For an example separating the first two positions, see the
[bounded block ideal](alpha-row-positions.md).
