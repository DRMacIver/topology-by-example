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

## Conventions

- Definitions in the literature differ slightly. Most authors exclude discrete
  spaces, as here; some allow every point to be isolated, so that discrete
  spaces are almost discrete too.
- Some authors also require an almost discrete space to be Hausdorff.
