---
name: Almost discrete
aliases: []
role: secondary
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

Almost discrete spaces are the simplest non-[discrete](discrete.md) topological spaces: all of their topological complexity is concentrated at a single non-isolated point. Because the topology is determined entirely by the neighbourhood filter of that point, almost discrete spaces serve as a clean laboratory for testing convergence, compactness, and separation properties, including spaces built from ultrafilters or convergent sequences.

## Conventions

- Some authors allow at most one non-isolated point, so that discrete spaces
  are also almost discrete.
- Some authors also require an almost discrete space to be Hausdorff.
