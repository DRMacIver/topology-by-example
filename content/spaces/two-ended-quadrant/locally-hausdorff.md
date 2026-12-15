---
value: true
status: lean
lean: TopologyByExample.TwoEndedQuadrant.locallyHausdorffSpace
---
Every point $p = (x, y) \in A$ is Hausdorff-separated from every other point of $Q$: from another
point of $A$ by disjoint Euclidean open sets in the open subspace $A$, from $c$ by
$\{q \in A : q_1 < x + 1\}$ and $U_{x+1}$, and from $r$ by $\{q \in A : q_2 < y + 1\}$ and
$V_{y+1}$.

Hence the open subspace $Q \setminus \{r\}$ is Hausdorff and is a neighbourhood of $c$ and of every
point of $A$. Exchanging the coordinates and the two ends $c$ and $r$ shows that $Q \setminus \{c\}$
is an open Hausdorff neighbourhood of $r$. Thus $Q$ is
[locally Hausdorff](../../properties/locally-hausdorff.md). $\blacksquare$
