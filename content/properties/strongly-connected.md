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

In a strongly connected space every continuous real-valued function is constant. This strengthens [connectedness](../theorems/strongly-connected-implies-connected.md), for which only functions with two values matter, and it implies [pseudocompactness](../theorems/strongly-connected-implies-pseudocompact.md). Every [hyperconnected](../theorems/hyperconnected-implies-strongly-connected.md) and every [ultraconnected](../theorems/ultraconnected-implies-strongly-connected.md) space is strongly connected. The property is incompatible with good separation, since a [completely regular strongly connected space is indiscrete](../theorems/strongly-connected-completely-regular-implies-indiscrete.md). It can hold in a Hausdorff space, such as the [Golomb space](../spaces/golomb-space/index.md).

## Conventions

- Strongly connected spaces are also called *ultrapseudocompact*.
- The phrase "strongly connected" has unrelated meanings elsewhere, such as
  the one for directed graphs.
