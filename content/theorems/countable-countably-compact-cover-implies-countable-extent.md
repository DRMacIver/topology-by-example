---
name: Countable covers by countably compact sets give countable extent
kind: general
status: lean
lean: TopologyByExample.countableExtent_of_countable_countablyCompact_cover
concerns:
  properties: [countably-compact, countable-extent]
---
## Statement

If a space $X$ is the union of countably many [countably compact](../properties/countably-compact.md) subsets, then $X$ has [countable extent](../properties/countable-extent.md).

## Proof

Write $X = \bigcup_{i \in I} K_i$ with $I$ countable and each $K_i$ countably compact. Let $D \subseteq X$ be a closed discrete subset. Then $D$ has no accumulation point in $X$: every point of $D$ has a neighbourhood meeting $D$ only at itself, and every point of $X \setminus D$ lies in the open set $X \setminus D$ disjoint from $D$.

For each $i \in I$, the subset $D \cap K_i$ must be finite: if $D \cap K_i$ were infinite, [countable compactness](../properties/countably-compact.md) of $K_i$ would give an accumulation point of $D \cap K_i$ in $K_i$, which would also be an accumulation point of $D$ in $X$. Hence $D = \bigcup_{i \in I} (D \cap K_i)$ is a countable union of finite sets and is therefore countable. Thus $X$ has [countable extent](../properties/countable-extent.md). $\blacksquare$
