---
name: Para-Lindelöf
role: secondary
cross_ids:
  pi-base: P000105
lean: TopologyByExample.ParaLindelofSpace X
lean_invariant: TopologyByExample.Homeomorph.para_iff
forms:
  adjective: para-Lindelöf
  predicate: is para-Lindelöf
  negation: is not para-Lindelöf
  plural: are para-Lindelöf
  plural_negation: are not para-Lindelöf
---
## Definition

Every open cover of $X$ has a locally countable open refinement, meaning that each point has a neighbourhood meeting at most countably many members of the refinement.

## Motivation

Para-Lindelöfness is a covering property that weakens both [paracompactness](paracompact.md) and the [Lindelöf](lindelof.md) property by replacing local finiteness with local countability. It sits in the hierarchy of covering properties alongside [metacompactness](metacompact.md) and has been studied extensively in connection with [collectionwise normality](collectionwise-normal.md) and metrization theory, where the question of whether every [regular](regular.md) para-Lindelöf space is paracompact motivated several delicate constructions.
