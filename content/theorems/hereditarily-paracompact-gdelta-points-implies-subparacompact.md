---
name: Hereditarily paracompact spaces with $G_\delta$ points are subparacompact
kind: implication
hypotheses: [hereditarily-paracompact, gdelta-points]
conclusion: subparacompact
status: lean
lean: TopologyByExample.HereditarilyParacompactSpace.subparacompact_of_gdelta_points
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
space with [$G_\delta$ points](../properties/gdelta-points.md) is
[subparacompact](../properties/subparacompact.md).

## Proof

*Every countable compact subset $E$ is a $G_\delta$ set.* For each point
of $E$ choose countably many open neighbourhoods whose intersection is that
singleton. There are only countably many finite unions of the chosen sets, so
only countably many that contain $E$. We show that their intersection is $E$.
Let $y\notin E$. Each point of $E$ has a chosen neighbourhood missing $y$. By
compactness finitely many of these cover $E$, and their union misses $y$.

*The space is subparacompact.* Let $(U_i)_{i\in I}$ be an open cover. For each $x$ choose $i(x)$ with
$x\in U_{i(x)}$. By [shrinking the neighbourhood](hereditarily-paracompact-shrinking.md)
we obtain an open $V_x$ containing $x$ such that
$$
E_x=\overline{V_x}\setminus U_{i(x)}
$$
is [Noetherian](../properties/noetherian.md). We may intersect $V_x$
with $U_{i(x)}$, since every subspace of a Noetherian space is Noetherian.
Thus $E_x$ is compact and [countable](noetherian-gdelta-points-countable.md),
as it inherits $G_\delta$ points. Write $E_x=\bigcap_n H_{xn}$ with
$H_{xn}$ open in the ambient space.

The whole space is paracompact, so the cover by the sets $V_x$ has a locally
finite open refinement $\mathcal W$. For each $W\in\mathcal W$ choose a point
$x_W$ with $W\subseteq V_{x_W}$, and write $i_W=i(x_W)$. Consider the closed sets
$$
F_{Wn}=\overline W\setminus H_{x_W n}.
$$
A point of $\overline W$ outside $U_{i_W}$ lies in
$\overline{V_{x_W}}\setminus U_{i_W}=E_{x_W}\subseteq H_{x_W n}$. Hence
$F_{Wn}\subseteq U_{i_W}$. A point of $W$ lies in $V_{x_W}\subseteq U_{i_W}$,
so it is not in $E_{x_W}$ and is missed by some $H_{x_W n}$. Hence the sets
$F_{Wn}$ with $n\in\mathbb N$ cover $W$.

For fixed $n$ the sets $F_{Wn}$ form a locally finite family, since an open set
meeting $\overline W$ meets $W$. For $i\in I$ let $F_{ni}$ be the union of the
sets $F_{Wn}$ with $i_W=i$. By local finiteness $F_{ni}$ is closed. It is
contained in $U_i$, and for fixed $n$ the family $(F_{ni})_{i\in I}$ is again
locally finite. All these families together cover the space, so the
[criterion for locally finite families of closed sets](locally-finite-closed-layers-imply-subparacompact.md)
gives subparacompactness. $\blacksquare$
