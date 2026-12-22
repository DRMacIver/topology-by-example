---
name: "A light map bounds the dimension of its domain"
kind: general
concerns: {properties: [compact, t2, totally-disconnected, dim-at-most-one]}
status: lean
lean: TopologyByExample.MonotoneLight.coveringDimLe_of_light
---
## Statement

Let $f:A\to B$ be continuous, with $A$ compact Hausdorff and $B$
Hausdorff. Suppose all fibres are [totally disconnected](../properties/totally-disconnected.md).
If the [covering dimension](../properties/dim-at-most-one.md) of $B$
is at most $n$ for some $n\in\mathbb N$, then so is that of $A$.

## Proof

Fix a finite open cover $(U_i)$ of $A$. Over each $b\in B$, the compact
totally disconnected fibre has a clopen base since its
[quasi-components](compact-t2-component-quasi-component.md) are singletons
and compactness reduces intersections inside an open set to finite ones.
Take a finite clopen refinement on the fibre and subtract earlier pieces
from each piece to get a partition. Group pieces assigned to the same $U_i$.
By normality,
thicken the resulting disjoint compact sets to disjoint open sets
$O_{b,i}\subseteq U_i$. They cover the inverse image of
$$
 V_b=B\setminus f\bigl(A\setminus\textstyle\bigcup_i O_{b,i}\bigr),
$$
an open neighbourhood of $b$ since $f$ is closed.

If $A$ is empty there is nothing to show. Otherwise finitely many
$V_b$ cover $f(A)$ and hence $B$, since each contains $B\setminus f(A)$.
Shrink this finite cover to an open cover $(W_b)$ of multiplicity at most
$n+1$. The sets
$$
 T_i=\bigcup_b \bigl(f^{-1}(W_b)\cap O_{b,i}\bigr)
$$
cover $A$ and refine the original cover. At any point, each $W_b$
containing its image contributes to at most one $T_i$ by disjointness.
Thus the multiplicity is at most $n+1$. $\blacksquare$
