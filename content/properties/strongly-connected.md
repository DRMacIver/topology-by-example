---
name: Strongly connected
aliases: [ultrapseudocompact]
cross_ids:
  steen-seebach: strongly-connected
  pi-base: P000060
lean: TopologyByExample.StronglyConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.stronglyConnectedSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class, so the two agree by unfolding.
  lean: [TopologyByExample.stronglyConnectedSpace_iff]
forms:
  adjective: strongly connected
  predicate: is strongly connected
  negation: is not strongly connected
  plural: are strongly connected
  plural_negation: are not strongly connected
---
## Definition

A space $X$ is **strongly connected** if every continuous function
$f : X \to \mathbb{R}$ is constant.

## Conventions

- Strongly connected spaces are also called *ultrapseudocompact*.
- The phrase "strongly connected" has unrelated meanings elsewhere, such as
  the one for directed graphs.
