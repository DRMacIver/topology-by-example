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

The shrinking property captures the ability to tighten every open cover into a closed-closure refinement with the same index set, a key tool in constructing partitions of unity and extending continuous functions. Every [paracompact](paracompact.md) [Hausdorff](t2.md) space is shrinking, and every shrinking space is [normal](normal.md) (shrinking finite open covers is equivalent to normality). Studying shrinking spaces clarifies how much of paracompactness is needed for covering-shrinking lemmas, and distinguishes [metacompact](metacompact.md) normal spaces from stronger covering classes.
