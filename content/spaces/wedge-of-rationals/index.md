---
name: Countable wedge of rationals
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.WedgeOfRationals
  module: TopologyByExample.Spaces.CountableFullyNormalWave2
forms:
  subject: the countable wedge of rationals
---
## Definition

The **countable wedge of rationals** is obtained from the disjoint union $\mathbb{N} \times \mathbb{Q}$ of countably many copies of the rational numbers by identifying all origins $(n, 0)$ to a single apex point $\ast$, with the quotient topology: a set $U$ is open if each branch slice $\{q \in \mathbb{Q} \setminus \{0\} : (n, q) \in U\}$ is open in $\mathbb{Q} \setminus \{0\}$ and, whenever $\ast \in U$, for every $n \in \mathbb{N}$ there exists $\varepsilon_n > 0$ such that $(n, q) \in U$ whenever $0 < |q| < \varepsilon_n$.

## Description

It is a [countable](countable.md), [T₁](t1.md), [regular](regular.md) (hence fully normal), [Fréchet–Urysohn](frechet-urysohn.md) space that is [not first countable](first-countable.md) at the apex and [not of second category](second-category.md) because it has no isolated points.
