---
name: Almost discrete
aliases: []
role: secondary
counted: false
cross_ids:
  pi-base: P000203
lean: TopologyByExample.AlmostDiscreteSpace X
lean_invariant: TopologyByExample.Homeomorph.almostDiscreteSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class, so the two agree by unfolding.
  lean: [TopologyByExample.almostDiscreteSpace_iff]
forms:
  adjective: almost discrete
  predicate: is almost discrete
  negation: is not almost discrete
  plural: are almost discrete
  plural_negation: are not almost discrete
---
## Definition

A space $X$ is **almost discrete** if exactly one point of $X$ is not isolated:
there is a point $p \in X$ such that $\{p\}$ is not open and $\{x\}$ is open for
every $x \ne p$.

In particular an almost discrete space has at least two points, since the only
point of a one-point space is isolated, and no discrete space is almost discrete.

## Motivation

In an almost discrete space all points but one are isolated, so the topology is described entirely by the neighbourhood filter of the remaining point. This makes such spaces convenient for constructing examples with prescribed convergence, from the [Arens–Fort space](../spaces/arens-fort-space/index.md) to spaces built from ultrafilters. Every almost discrete space is a [door space](../theorems/almost-discrete-implies-door.md), [scattered](../theorems/almost-discrete-implies-scattered.md) and [ultraparacompact](../theorems/almost-discrete-implies-ultraparacompact.md), whatever the filter is.

## Conventions

- Some authors allow at most one non-isolated point, so that discrete spaces
  are also almost discrete.
- Some authors also require an almost discrete space to be Hausdorff.
