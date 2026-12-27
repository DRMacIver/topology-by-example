---
name: 'Subparacompactness and the continuum'
order: 31
status: lean
lean: TopologyByExample.ThinDeletion.subpara_bound
when: [polish, uncountable]
---
## Statement

For uncountable Polish $X$, the refinement $X_\kappa$ is
[subparacompact](../../../properties/subparacompact.md)
if and only if $\mathfrak c\le\kappa$.

## Proof

*At or above the continuum.* Let $\mathcal U$ be a refined open
cover. By the [open difference formula](open-difference.md)
write each member as $A=V_A\setminus N_A$ with $V_A$ originally
open and $N_A$ an allowed deletion. Choose countably many $A$
whose $V_A$ cover $X$. For each chosen $A$ we give countably
many open refinements of $\mathcal U$ so each point of $V_A$
belongs to exactly one member of at least one refinement.

Since $X_\kappa$ is a [$G_\delta$ space](gdelta.md), write the
complement of $A$ as $\bigcap_n G_n$ with $G_n$ refined open.
Each family
$$
 \{A\}\cup\{U\cap G_n:U\in\mathcal U\}
$$
covers the space. A point of $A$ misses some $G_n$, so in
that family it belongs only to $A$.

For the [closed discrete set](closed-discrete.md) $N_A$, pick
$U_x\in\mathcal U$ containing $x$ for each $x\in X$. The
sets $U_x\setminus(N_A\setminus\{x\})$ form an open refinement,
and any $x\in N_A$ belongs only to its own member. Combining
these lists over the chosen $A$ gives the required sequence.

*Below the continuum.* Subparacompactness implies
[submetacompactness](../../../theorems/subparacompact-implies-submetacompact.md),
hence [countable metacompactness](../../../theorems/submetacompact-implies-countably-metacompact.md),
which [fails](countable-metacompactness.md). $\blacksquare$
