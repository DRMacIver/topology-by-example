---
name: Core compactness and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: core-compact
status: lean
lean: TopologyByExample.CofiniteRefinement.coreCompactSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is
[core-compact](../properties/core-compact.md) if and only if $X$ is core-compact.

## Proof

For arbitrary subsets $A\subseteq B$, write $A\ll B$ if every open cover of $B$ has a
finite subfamily covering $A$. This relation is unchanged. Indeed every original cover
is a refined cover. In the opposite direction choose basic neighbourhoods
$U_x\setminus F_x$ of the points of $B$ inside members of a refined cover. If $A\ll B$
in $X$, finitely many of the $U_x$ cover $A$. The corresponding cover members leave
only finitely many points of $A$ to cover.

Suppose $R(X)$ is core-compact. For $x\in U$ with $U$ open in $X$, take a basic
neighbourhood $V\setminus F$ of $x$ way below $U$ in the refinement. In $X$ we have
$V\cap U\ll U$, since restoring finitely many points of $U$ preserves the finite
subcover condition.

Conversely suppose $X$ is core-compact and $x\in U\setminus F$ is in a basic open set.
As in the proof for [local compactness](cofinite-refinement-locally-compact.md),
shrink $U$ to an open neighbourhood $V$ of $x$ so that every open neighbourhood of $x$
in $X$ contains $V\cap F$. Choose $x\in Z\ll V$ with $Z$ open in $X$. Any cover of
$U\setminus F$ by original opens covers $V$. Thus $Z\setminus F\ll U\setminus F$ in
$X$, hence also in $R(X)$, where $Z\setminus F$ is open. $\blacksquare$
