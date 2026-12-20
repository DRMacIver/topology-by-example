---
name: Scott topology on ω₁ + 1
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OmegaOneSuccScottSpace
  module: TopologyByExample.Spaces.DomainTheorySpaces
forms:
  subject: the Scott topology on ω₁ + 1
---
## Definition

The [ordinal](../../glossary/ordinal-and-cofinality.md) $\omega_1 + 1$ equipped with the [Scott topology](../../glossary/scott-topology.md) of its usual well-order: the nonempty open sets are the principal upper rays $\uparrow \alpha = \{\beta \le \omega_1 : \alpha \le \beta\}$ for non-limit ordinals $\alpha < \omega_1$ (namely $0$ and successor ordinals $\gamma + 1$ with $\gamma < \omega_1$).

## Description

Every compact element of the complete well-ordered chain $\omega_1 + 1$ is either $0$ or a countable successor ordinal, so the space is a [B-space](b-space.md) and a [d-space](d-space.md), hence a sober, locally compact, coherent, algebraic domain with a base of compact open sets. Because $\omega_1 + 1$ is well-ordered, the open rays are reversely well-ordered by inclusion and the space is [Noetherian](noetherian.md). Yet the top element $\omega_1$ has cofinality $\omega_1$, so the space is [not first countable](first-countable.md), [not $T_D$](t-d.md), and [uncountable](countable.md).
