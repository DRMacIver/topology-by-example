---
name: Shrinking
role: secondary
cross_ids:
  pi-base: P000193
lean: TopologyByExample.ShrinkingSpace X
lean_invariant: TopologyByExample.Homeomorph.shrinking_iff
forms:
  adjective: shrinking
  predicate: is shrinking
  negation: is not shrinking
  plural: are shrinking
  plural_negation: are not shrinking
---
## Definition

For every open cover $\mathcal U$ of $X$ there are open sets $W_U$, one for each $U \in \mathcal U$, covering $X$ and satisfying $\overline{W_U}\subseteq U$ for every $U$.

## Motivation

In a shrinking space the members of any open cover can be made smaller so that their closures lie in the original members. For finite covers this is equivalent to normality, so the property strengthens [normality](../theorems/shrinking-implies-normal.md), and it also implies [countable paracompactness](../theorems/shrinking-implies-countably-paracompact.md). Every [normal paracompact](../theorems/normal-paracompact-implies-shrinking.md) space is shrinking, and so is every [normal submetacompact](../theorems/submetacompact-normal-implies-shrinking.md) one. The [ordinal space $\omega_1$](../spaces/omega-one/index.md) is shrinking but not paracompact.
