---
name: Local compactness of the Smyth powerdomain
kind: transfer
operator: smyth-powerdomain
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.SmythPowerdomain.locallyCompactSpace_iff
---
## Statement

The [Smyth powerdomain](../operators/smyth-powerdomain.md) $\mathcal P_S(X)$
is [locally compact](../properties/locally-compact.md) if and only if $X$ is.

## Proof

Write $\uparrow A$ for the [saturation](../properties/coherent.md) of a set
$A\subseteq X$. It lies in every open set containing $A$, so it is compact
whenever $A$ is compact.

Suppose $X$ is locally compact and $K\in\square U$ with $U$ open. By
covering $K$ with the interiors of finitely many compact neighbourhoods
inside $U$ and taking their union, find a compact $L$ with
$K\subseteq\operatorname{int}L\subseteq L\subseteq U$. Then
$$K\in\square(\operatorname{int}L)\subseteq\square(\uparrow L)\subseteq\square U.$$
The middle box is compact. It contains the point $\uparrow L$, and
every open set containing that point contains the whole box.

Conversely, suppose $\mathcal P_S(X)$ is locally compact. Given
$x\in U$ with $U$ open, choose a compact neighbourhood $\mathcal A$ of
$\uparrow\{x\}$ inside $\square U$. It contains some open box
$\square V$ around $\uparrow\{x\}$. Every $y\in V$ belongs to
$\uparrow\{y\}\in\mathcal A$, so
$$x\in V\subseteq\bigcup\mathcal A\subseteq U.$$
The union is compact. Given an open cover of it, form the boxes of
all finite unions of cover members. They cover $\mathcal A$ by
compactness of its members. Finitely many boxes suffice by compactness
of $\mathcal A$, giving a finite subcover of the union. $\blacksquare$
