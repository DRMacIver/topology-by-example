---
name: Countable deletions preserve the Gerlits–Nagy γ property
kind: transfer
operator: cocountable-refinement
rule: iff-all
property: gamma-space
status: lean
lean: TopologyByExample.CocountableRefinement.gamma_iff
---
## Statement

A space $X$ has the [Gerlits–Nagy $\gamma$ property](../properties/gamma-space.md)
if and only if its [cocountable refinement](../operators/cocountable-refinement.md)
$X^*$ does.

## Proof

The continuous identity $X^*\to X$ gives the
[reverse implication](gamma-space-continuous-images.md).
Suppose $X$ has the $\gamma$ property and let $\mathcal U$ be an
$\omega$-cover of $X^*$. As in the
[proof for the $\delta$ property](cocountable-refinement-delta-space.md),
choose a countable refinement $A_i\setminus C_i\subseteq U_i$
still covering all finite sets, with $A_i$ open in $X$, $C_i$
countable and $U_i\in\mathcal U$. This applies since
[$\gamma$ implies $\delta$](gerlits-nagy-delta.md).

Exhaust $D=\bigcup_i C_i$ by increasing finite sets $D_n$.
For each $n$ take the family of $A_i$ with $D_n\subseteq A_i\setminus C_i$.
It still covers all finite sets, since we can adjoin $D_n$ to
any finite set before covering it. By
[indexed selection](gamma-indexed-open-families.md) choose one label
$i_n$ per family so that every point belongs to $A_{i_n}$ eventually.
Points outside $D$ then belong to $U_{i_n}$ eventually. Points of $D$
do too, since $D_n\subseteq U_{i_n}$. Each $U_{i_n}$ is proper,
so it can occur only finitely often. Thus the chosen sets form a
$\gamma$-subcover. $\blacksquare$
