---
name: Real cofinite fan
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CorePowerTransfers.RealCofiniteFan
  module: TopologyByExample.Operators.ConsolidatedPart03
forms:
  subject: the real cofinite fan
---
## Definition

Let $X = \{v\} \cup (\mathbb{R} \times \mathbb{R})$ with a single non-isolated point $v$. Every point $(x, y) \in \mathbb{R} \times \mathbb{R}$ is isolated, and a set $U \subseteq X$ containing $v$ is open if and only if for every $y \in \mathbb{R}$ the set $\{x \in \mathbb{R} : (x, y) \notin U\}$ is finite.

## Description

The real cofinite fan is [Fréchet–Urysohn](frechet-urysohn.md), hence [sequential](sequential.md) and of [countable tightness](countable-tightness.md). Its [countable power](../countable-power-real-cofinite-fan/index.md) fails countable tightness, sequentiality, and the Fréchet–Urysohn property.
