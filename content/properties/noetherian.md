---
name: Noetherian
aliases: [hereditarily compact]
role: secondary
cross_ids:
  pi-base: P000208
lean: TopologicalSpace.NoetherianSpace X
lean_invariant: TopologyByExample.Homeomorph.noetherianSpace_iff
forms:
  adjective: Noetherian
  predicate: is Noetherian
  negation: is not Noetherian
  plural: are Noetherian
  plural_negation: are not Noetherian
---
## Definition

A space $X$ is **Noetherian** if every ascending chain $U_0 \subseteq U_1 \subseteq U_2 \subseteq \dots$ of open subsets of $X$ eventually stabilises.

Equivalently, every descending chain of closed subsets of $X$ eventually stabilises (by taking complements); equivalently, every open subset of $X$ is compact, or every subspace of $X$ is compact. If an open set $U$ had an open cover with no finite subcover, recursively choosing sets adding new points would yield a strictly ascending chain of open sets; conversely, if $U_0 \subsetneq U_1 \subsetneq \dots$ were a strictly ascending chain of open sets, then $\{U_n : n \in \mathbb{N}\}$ would cover the open set $\bigcup_n U_n$ with no finite subcover.
