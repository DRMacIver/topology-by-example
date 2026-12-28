---
name: Closed sets in σ-compact KC spaces with a $G_\delta$-diagonal
kind: implication
hypotheses: [sigma-compact, kc-space, gdelta-diagonal]
conclusion: gdelta-space
status: lean
lean: TopologyByExample.GDeltaSpace.of_sigmaCompact_kc_diagonal
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [KC](../properties/kc-space.md)
space with a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md)
is a [$G_\delta$ space](../properties/gdelta-space.md).

## Proof

Write $X=\bigcup_n K_n$ with each $K_n$ compact. Given a closed
set $F$, each $F\cap K_n$ is compact and hence a
[$G_\delta$](lindelof-gdelta-diagonal-compact-subsets.md), since
$X$ is Lindelöf. As $X$ is KC, $X\setminus K_n$ is open. Thus
$$
F=\bigcap_n\bigl((X\setminus K_n)\cup(F\cap K_n)\bigr)
$$
is a countable intersection of $G_\delta$ sets. $\blacksquare$
