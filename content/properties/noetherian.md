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

## Motivation

Noetherian spaces are the topological counterpart of Noetherian rings: the prime spectrum of any Noetherian ring with the Zariski topology is Noetherian, and every closed subset of a Noetherian space decomposes uniquely into finitely many irreducible components. In the [Hausdorff](t2.md) setting, hereditary compactness forces every Noetherian space to be [finite](finite.md), so interesting infinite examples are inherently non-Hausdorff and arise primarily in algebraic geometry and order theory. The property is strictly stronger than [compactness](compact.md) and is closely tied to [sober](sober.md) spaces.
