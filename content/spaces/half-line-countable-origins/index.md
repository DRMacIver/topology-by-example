---
name: Half-line with countably many origins
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.HalfLineCountableOrigins.nontrivial}
lean:
  type: TopologyByExample.HalfLineCountableOrigins
  module: TopologyByExample.Spaces.FrontierSpaces2
forms:
  subject: the half-line with countably many origins
---
## Definition

Take the disjoint union $(0, \infty) \sqcup \mathbb{N}$. A subset $U$ is open if and only if $U \cap (0, \infty)$ is open in $(0, \infty)$ and, for every $n \in \mathbb{N}$ with $n \in U$, there exists $\varepsilon > 0$ such that $(0, \varepsilon) \subseteq U$. Thus each point $n \in \mathbb{N}$ serves as a separate origin attached to $(0, \infty)$.

## Description

This space is [T₁](t1.md), [locally a Euclidean half-line](locally-half-line.md) and [contractible](contractible.md), but it is neither [Hausdorff](t2.md) nor [paracompact](paracompact.md).
