---
name: 'Countable ordinals with two points at infinity'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "(isEmpty_or_nonempty _).resolve_left fun _ ↦ TopologyByExample.RankExtension.not_locallyCompactSpace inferInstance"}
lean:
  type: TopologyByExample.RankExtension
  module: TopologyByExample.Spaces.RankExtension
forms:
  subject: 'the two-point extension of the countable ordinals'
---
## Definition

Adjoin $p,q$ to the open subspace $Y=[0,\omega_1)$ of [countable ordinals](../omega-one/index.md). A basic neighbourhood of either new point consists of that point and $Y\setminus F$, where $F$ is closed in $Y$ and has only finitely many accumulation points.

## Description

The two new points have [countable tightness](countable-tightness.md), although a sequence [converging to either](unique-sequential-limits.md) must be eventually constant. The two compact sheets meet in a noncompact space, so [coherence fails](coherent.md).
