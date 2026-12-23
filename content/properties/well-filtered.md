---
name: Well-filtered
aliases: []
role: secondary
lean: TopologyByExample.WellFilteredSpace X
lean_invariant: TopologyByExample.Homeomorph.wellFilteredSpace_iff
forms:
  adjective: well-filtered
  predicate: is well-filtered
  negation: is not well-filtered
  plural: are well-filtered
  plural_negation: are not well-filtered
---
## Definition

A subset $S$ of a topological space $X$ is *[saturated](../glossary/specialisation-preorder.md)* if it equals the intersection of all open subsets of $X$ containing $S$, or equivalently if $S$ is upward-closed under the [specialisation preorder](../glossary/specialisation-preorder.md) $x \le_\tau y \iff x \in \overline{\{y\}}$. A family $\mathcal{K}$ of subsets of $X$ is *filtered* if it is nonempty and for any $K_1, K_2 \in \mathcal{K}$ there exists $K_3 \in \mathcal{K}$ with $K_3 \subseteq K_1 \cap K_2$.

A space $X$ is **well-filtered** if whenever $\mathcal{K}$ is a filtered family of compact saturated subsets of $X$ and $U \subseteq X$ is an open set with $\bigcap \mathcal{K} \subseteq U$, there exists $K \in \mathcal{K}$ such that $K \subseteq U$.

## Motivation

Well-filteredness is a central compactness-like property in non-Hausdorff
topology and domain theory, capturing the Hofmann–Mislove behaviour of
intersections of filtered families of compact saturated sets. Every
[sober](sober.md) space is well-filtered, and every well-filtered [T₀](t0.md)
space is a [d-space](d-space.md), placing the property squarely between sober
spaces and monotone convergence spaces.

## Conventions

Some authors also require a well-filtered space to be [T₀](t0.md).
