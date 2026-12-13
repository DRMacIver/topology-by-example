---
name: Continuum sequential fan
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
  module: TopologyByExample.Operators.CoreProductTransfers
forms:
  subject: the continuum sequential fan
---
## Definition

Let $I = \mathbb{N}^{\mathbb{N}}$. The **continuum sequential fan** has underlying set $\{\infty\} \cup (I \times \mathbb{N})$. Every point $(f, n) \in I \times \mathbb{N}$ is isolated, and a set containing $\infty$ is open if and only if for every $f \in I$ it contains all but finitely many points $(f, n)$.

## Description

The continuum sequential fan is [Fréchet–Urysohn](frechet-urysohn.md) and hence countably tight.
