---
name: Disjoint sum of indiscrete spaces of all finite sizes
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SatW2SumFiniteIndiscrete.Space
  module: TopologyByExample.Spaces.SumOfFiniteIndiscreteSpaces
forms:
  subject: the disjoint sum of indiscrete spaces of all finite sizes
---
## Definition

The underlying set is the disjoint union $\Sigma = \bigsqcup_{n \ge 1} I_n$, where $I_n = \{0, 1, \dots, n - 1\}$ has $n$ elements. A subset $U \subseteq \Sigma$ is open if for every $n \ge 1$, either $I_n \subseteq U$ or $I_n \cap U = \emptyset$. Equivalently, $\Sigma$ is the topological disjoint union of the indiscrete spaces $I_n$ for $n = 1, 2, 3, \dots$.

## Description

The space has [open homeomorphism orbits](open-orbits.md), namely the summands $I_n$, so it has [infinitely many orbits](finitely-many-orbits.md) and is [not T₁](t1.md).
