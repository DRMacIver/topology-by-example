---
name: σ-compact functionally Hausdorff totally disconnected spaces are totally separated
kind: implication
hypotheses: [sigma-compact, functionally-hausdorff, totally-disconnected]
conclusion: totally-separated
status: lean
lean: TopologyByExample.totallySeparatedSpace_of_sigmaCompactSpace_of_functionallyHausdorffSpace
---
## Statement

A [σ-compact](../properties/sigma-compact.md) and [functionally Hausdorff](../properties/functionally-hausdorff.md)
space that is [totally disconnected](../properties/totally-disconnected.md) is
[totally separated](../properties/totally-separated.md).

## Proof

Let $X$ be such a space and let $K_0,K_1,\dots$ be compact sets that cover $X$. Let $\Phi$ be the set of
continuous functions $X\to\mathbb R$, and let $e\colon X\to\mathbb R^\Phi$ be the map $e(x)=(f(x))_{f\in\Phi}$. It is
continuous, and it is injective because $X$ is functionally Hausdorff. Let $Y=e(X)$. As a subspace of $\mathbb R^\Phi$ it is
Hausdorff and regular. It is covered by the compact sets $L_n=e(K_n)$, so it is Lindelöf, and hence [normal](regular-lindelof-implies-normal.md). The map
$e$ restricts to a homeomorphism from the compact set $K_n$ to the Hausdorff space $L_n$. So $L_n$ is a totally disconnected compact
Hausdorff space, and any two disjoint closed subsets of $L_n$ are separated by a clopen subset of $L_n$.

(1) Let $F$ and $G$ be disjoint closed subsets of $Y$ and let $n\in\mathbb N$. There are disjoint closed subsets $F'$ and
$G'$ of $Y$ whose interiors contain $F$ and $G$ respectively, and such that $L_n$ is contained in the union of the
interiors. Indeed, there is a clopen subset $C$ of $L_n$ that contains $F\cap L_n$ and is disjoint from $G$. Then
$F\cup C$ and $G\cup(L_n\setminus C)$ are disjoint closed sets that cover $L_n$. By normality they have open neighbourhoods with
disjoint closures, and we take these closures as $F'$ and $G'$.

Let $x\neq x'$ be points of $X$. Start with $F_0=\{e(x)\}$ and $G_0=\{e(x')\}$, and apply (1) for $n=0,1,\dots$ in
turn to get disjoint closed sets $F_{n+1}$ and $G_{n+1}$ from $F_n$ and $G_n$. Let $W$ be the union of the interiors of the sets
$F_n$, and let $W'$ be the union of the interiors of the sets $G_n$. Both are open. They are disjoint, since the
sequences increase and $F_n\cap G_n=\emptyset$ for all $n$. They cover $Y$, since $L_n$ is contained in the union of the interiors of
$F_{n+1}$ and $G_{n+1}$. So $W$ is clopen in $Y$, and it contains $e(x)$ but not $e(x')$. The set $e^{-1}(W)$ is
clopen in $X$ and contains $x$ but not $x'$. $\blacksquare$
