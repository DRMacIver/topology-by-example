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

The para-Lindelöf property asks for locally countable open refinements, and so weakens both [paracompactness](../theorems/paracompact-implies-para-lindelof.md) and the [Lindelöf](../theorems/lindelof-implies-para-lindelof.md) property. It implies being [meta-Lindelöf](../theorems/para-lindelof-implies-meta-lindelof.md), where refinements need only be point-countable. A para-Lindelöf space that is merely [weakly Lindelöf](../theorems/para-lindelof-weakly-lindelof-implies-lindelof.md) is already Lindelöf. For [locally countable](../theorems/locally-countable-meta-lindelof-implies-para-lindelof.md) spaces being para-Lindelöf is equivalent to being meta-Lindelöf.
