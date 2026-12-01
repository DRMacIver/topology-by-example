---
name: Continuum power of the real line
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RealsContinuumPower
  module: TopologyByExample.Spaces.RealsContinuumPower
forms:
  subject: the continuum power of the real line
---
## Definition

Let $I=[0,1]$. The space $\mathbb R^I$ has the product topology. Its points are
all real-valued functions on $I$, and a basic open set restricts only finitely
many function values to open subsets of the real line.

## Description

The space is [completely regular](completely-regular.md),
[path connected](path-connected.md), [locally path connected](locally-path-connected.md)
and [separable](separable.md). The coordinatewise natural-number inclusion
identifies a closed subspace with $\mathbb N^I$, which obstructs
[normality](normal.md) and [countable metacompactness](countably-metacompact.md).
