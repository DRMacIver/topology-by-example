---
name: Dimension at most one from two ultraparacompact subspaces
kind: general
concerns: {properties: [completely-normal, ultraparacompact, dim-at-most-one]}
status: lean
lean: TopologyByExample.ColourGraph.dimension_of_two_pieces
references:
  - {source: engelking-dimension-1978, locator: "Corollary 3.1.18, p. 215", note: "for hereditarily normal spaces covered by n+1 subspaces of covering dimension at most zero"}
---
## Statement

A [completely normal](../properties/completely-normal.md) space $X$
which is the union of two [ultraparacompact](../properties/ultraparacompact.md)
subspaces has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Write $X=S\cup T$ and take a finite open cover $(U_i)$ of $X$.
On $S$ take a disjoint relative open refinement and group the
refining sets by the index $i$ they refine, choosing one such
index for each set. This gives a clopen partition $(A_i)$ of
$S$ with $A_i\subseteq U_i$.

The sets $A_i$ and $S\setminus A_i$ are separated in $X$ since
both are relatively closed in $S$. By complete normality choose
disjoint open sets $P_i,Q_i$ in $X$ containing them respectively.
Put
$$
G_i=U_i\cap P_i\cap\bigcap_{j\ne i}Q_j.
$$
These sets are open and pairwise disjoint, and cover $S$ since
each contains $A_i$. Obtain in the same way disjoint open sets
$H_i\subseteq U_i$ covering $T$. The sets $G_i\cup H_i$ form an
open shrinking of the given cover with at most two members
through any point. $\blacksquare$
