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

First, every compact subset $E$ with at most countably many points is $G_\delta$.
For each point of $E$ choose countably many open neighbourhoods whose
intersection is that singleton. From the combined list take all finite
unions that cover $E$. There are only countably many. Given $y\notin E$,
each point of $E$ has a neighbourhood on the list missing $y$. Finitely
many of these cover $E$ by compactness, so the intersection of the chosen
unions is precisely $E$.

Let $(U_i)_{i\in I}$ be an open cover. For each $x$ choose $i(x)$ with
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

Take a locally finite open refinement $\mathcal W$ of the cover by the
$V_x$, and for each $W\in\mathcal W$ choose $x$ with $W\subseteq V_x$.
The closed sets
$$
F_{Wn}=\overline W\setminus H_{xn}
$$
lie in $U_{i(x)}$ and together cover $W$. For fixed $n$ they form a
locally finite family, since an open set meeting $\overline W$ meets $W$.
Group them by the index $i(x)$, taking the union within each group.
These unions are closed by local finiteness and still form a locally
finite family. Together the families cover the space, so the
[criterion for locally finite families of closed sets](locally-finite-closed-layers-imply-subparacompact.md)
gives subparacompactness. $\blacksquare$
