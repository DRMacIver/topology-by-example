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

## Motivation

Strong connectedness is a severe form of [connectedness](connected.md) in which real-valued continuous functions cannot distinguish any two points of the space. Every [hyperconnected](hyperconnected.md) or [ultraconnected](ultraconnected.md) space is strongly connected, and every strongly connected space is both connected and [pseudocompact](pseudocompact.md). In contrast, a [completely regular](completely-regular.md) space with more than one point can never be strongly connected, so the property marks spaces whose continuous real-valued functions are completely trivial.

## Conventions

- Strongly connected spaces are also called *ultrapseudocompact*.
- The phrase "strongly connected" has unrelated meanings elsewhere, such as
  the one for directed graphs.
