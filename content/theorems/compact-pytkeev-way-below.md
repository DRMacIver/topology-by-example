---
name: A way-below criterion for the Pytkeev property
kind: general
concerns:
  properties: [countable-tightness, core-compact, pytkeev]
status: lean
lean: TopologyByExample.PytkeevSpace.of_wayBelow
---
## Statement

Let $X$ have [countable tightness](../properties/countable-tightness.md).
For subsets of $X$ write $V\ll U$ if $V\subseteq U$ and every open
cover of $U$ has a finite subfamily covering $V$.

Suppose that for every countable $S\subseteq X$, every
$x\in\overline S\setminus S$ and every open neighbourhood $U$ of $x$,
there are sets $V_m$ with $V_0\ll U$, $V_{m+1}\ll V_m$ and
$S\cap V_m$ infinite for each $m\in\mathbb N$. Then $X$ has the
[Pytkeev property](../properties/pytkeev.md).

## Proof

Fix $x\in\overline A\setminus A$. Choose a countable $S\subseteq A$
with $x\in\overline S$. Let $Y$ consist of the points $y$ admitting
a countable family of infinite subsets of $S$ such that every
neighbourhood of $y$ contains one of them. It suffices to show that
$x\in\overline Y$. Indeed, some countable subset of $Y$ then has $x$
in its closure, and the union of the corresponding families works at $x$.

Suppose an open neighbourhood $U$ of $x$ misses $Y$. Take $V_m$ as
in the hypothesis. We adapt the [finite covers used to find a local
$\pi$-base](way-below-semiregular-local-pi-base.md). For each
$\alpha<\omega_1$ construct a finite open cover of $V_0$ so that
every finite selection of at most one set per cover leaves infinitely
many points of each $S\cap V_m$ uncovered.

At stage $\alpha$ the earlier covers give only countably many such
selections. List all the infinite remainders in $S\cap V_m$ for all
$m$, together with all their cofinite subsets. This list is countable.
Each point of $U$ has an open neighbourhood containing no member of
the list. Finitely many of these neighbourhoods cover $V_0$, and each
leaves infinitely many points of every earlier remainder uncovered.

Write the covers as $(G_{\alpha,i})_{i\in\mathbb N}$, repeating members
after the first $n_\alpha$ sets, which cover $V_0$. Start with $Z_0=X$
and put
$$
Z_{j+1}=\bigcup_{\gamma<\omega_1}\left(
Z_j\setminus\bigcup_{\alpha>\gamma}G_{\alpha,j}\right).
$$
Each $Z_j$ is closed by induction. Indeed, the increasing union of
$\omega_1$ closed sets is closed by countable tightness, since every
countable subset of the union lies in a single term.

Every $Z_j\cap V_m$ has a point missed by any prescribed finite
selection. This holds for $j=0$ by construction. For the induction
step choose $\gamma$ above the stages used by the selection and add
$G_{\alpha,j}$ for every $\alpha>\gamma$. No finite subfamily covers
$Z_j\cap V_{m+1}$. Therefore the enlarged family cannot cover
$Z_j\cap V_m$, since we could otherwise adjoin $X\setminus Z_j$ and
use $V_{m+1}\ll V_m$. Any point missed there belongs to $Z_{j+1}$.

For each $j$ take $z_j\in Z_j\cap V_0$. At all sufficiently late stages
$z_j$ misses the first $j$ sets of the cover. A single stage $\alpha$
works for every $j$, since $\omega_1$ has uncountable cofinality.
Then $z_{n_\alpha}$ misses the entire cover of $V_0$, a contradiction.
$\blacksquare$
