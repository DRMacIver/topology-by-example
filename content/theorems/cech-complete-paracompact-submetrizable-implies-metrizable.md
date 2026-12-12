---
name: Paracompact submetrizable Čech-complete spaces are metrizable
kind: implication
hypotheses: [cech-complete, paracompact, submetrizable]
conclusion: metrizable
status: lean
lean: TopologyByExample.metrizable_of_cech_paracompact_submetrizable
---
## Statement

Paracompact submetrizable Čech-complete spaces are metrizable.

## Proof

Fix a metric $d$ inducing a coarser topology, and neighbourhoods
$U_n(x)$ from the [cover criterion](cech-complete-cover-criterion.md).
For each $n\ge1$ take a locally finite open refinement $\mathcal V_n$
of the cover by the interiors of $U_n(x)\cap B_d(x,1/n)$. At stage $n$
take all intersections of one member from each of the first $n$ refinements.

These stages form a development. Otherwise there are a point $x$ and an
open neighbourhood $O$ of $x$ such that at each stage $n$ some member
contains both $x$ and a point $y_n\notin O$. Take an ultrafilter containing
every tail of $(y_n)$. For any fixed $i$, the members of $\mathcal V_i$
containing $x$ are finite in number and their union contains a tail.
The ultrafilter contains one of them, hence some $U_i(z_i)$.
It therefore converges. Its limit must be $x$ since $d(y_n,x)<2/n$,
contradicting that it contains the complement of $O$.

A paracompact Hausdorff space is [fully T₄](normal-paracompact-implies-fully-t4.md)
and hence [collectionwise normal](fully-t4-implies-collectionwise-normal.md).
[Bing's metrization theorem](bing-collectionwise-normal-moore-metrization.md)
now applies. $\blacksquare$
