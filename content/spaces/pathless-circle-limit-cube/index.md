---
name: Cube of the pathless circle limit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Pathless.Cube
  module: TopologyByExample.Spaces.PathlessConstruction
forms:
  subject: the cube of the pathless circle limit
---
## Definition

Let $K$ be the [pathless circle limit](../pathless-circle-limit/index.md).
Take $K\times K\times K$ with its product topology.

## Description

This [compact](compact.md), [separable](separable.md), [first countable](first-countable.md)
continuum is [locally connected](locally-connected.md) and
[totally path disconnected](totally-path-disconnected.md).
It [fails complete normality](completely-normal.md).
