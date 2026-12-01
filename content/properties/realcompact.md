---
name: Realcompact
aliases: []
role: secondary
lean: TopologyByExample.RealcompactSpace X
lean_invariant: TopologyByExample.Homeomorph.realcompactSpace_iff
definition_note:
  note: The class uses the closedness and embedding property of the evaluation map
    into the product of real lines indexed by continuous real functions. The displayed
    definition is equivalent by the closed-embedding characterization.
  lean:
  - TopologyByExample.realcompactSpace_iff_exists_closedEmbedding
references:
- source: gillman-jerison
  locator: Sections 5.9 and 11.12
forms:
  adjective: realcompact
  predicate: is realcompact
  negation: is not realcompact
  plural: are realcompact
  plural_negation: are not realcompact
---
## Definition

A space is **realcompact** if it is homeomorphic to a closed subspace of a product of copies of $\mathbb R$.

## Conventions

This definition includes complete regularity and Hausdorffness.
