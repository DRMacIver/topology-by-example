---
name: Pseudocompact
aliases: []
cross_ids:
  steen-seebach: pseudocompact
  pi-base: P000022
lean: TopologyByExample.PseudocompactSpace X
lean_invariant: TopologyByExample.Homeomorph.pseudocompactSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class, so the two agree by unfolding.
  lean: [TopologyByExample.pseudocompactSpace_iff]
references:
  - {source: willard, locator: "17J", note: "definition"}
  - {source: encyclopedia-general-topology, locator: "Article d-7, p. 177", note: "definition, noting that the original definition assumed complete regularity"}
  - {source: engelking, locator: "Section 3.10, p. 206", note: "requires pseudocompact spaces to be Tychonoff"}
forms:
  adjective: pseudocompact
  predicate: is pseudocompact
  negation: is not pseudocompact
  plural: are pseudocompact
  plural_negation: are not pseudocompact
---
## Definition

A space $X$ is **pseudocompact** if every continuous function
$f : X \to \mathbb{R}$ is bounded.

## Conventions

- Some authors also require pseudocompact spaces to be
  [completely regular](completely-regular.md) and T₁.
