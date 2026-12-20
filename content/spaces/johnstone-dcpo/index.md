---
name: Johnstone's non-sober dcpo
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.JohnstoneDcpoSpace
  module: TopologyByExample.Spaces.DomainTheorySpaces
forms:
  subject: Johnstone's non-sober dcpo
---
## Definition

The countable set $\mathbb{J} = \mathbb{N} \times (\mathbb{N} \cup \{\infty\})$ ordered by $(m, n) \le (m', n')$ if and only if either $m = m'$ and $n \le n'$, or $n' = \infty$ and $n \le m'$, equipped with its [Scott topology](../../glossary/scott-topology.md).

## Description

Constructed by Johnstone (1981), this is the classic example of a [countable](countable.md) [dcpo](../../glossary/dcpo.md) whose [Scott topology](scott.md) is [not sober](../../properties/sober.md). Every directed subset has a supremum, so the space is a [T₀](t0.md) [d-space](d-space.md), yet the entire space $\mathbb{J}$ is irreducible with no greatest element, and every Scott-open set containing a top element $(m, \infty)$ must meet infinitely many columns. Consequently the space is [not well-filtered](well-filtered.md), [not core-compact](core-compact.md), [not compact](compact.md), [not $T_D$](t-d.md), and [not first countable](first-countable.md).
