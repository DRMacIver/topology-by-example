---
name: Cocountable hedgehog
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SatW2CocountableHedgehog.nonempty}
lean:
  type: TopologyByExample.SatW2CocountableHedgehog.Hedgehog
  module: TopologyByExample.Spaces.CocountableHedgehogContraction
forms:
  subject: the cocountable hedgehog
---
## Definition

Identify the zero endpoints of $\omega_1$ copies of $[0,1]$ to a common
centre $p$. The positive part $(0,1]$ of each spine is open with its
usual topology. A basic neighbourhood of $p$ contains every spine in
full except for a countable set of indices $i$, on each of which it
contains an initial interval $[0,\varepsilon_i)$ of positive length.
The lengths may be chosen independently.

## Description

An uncountable set of spine endpoints accumulates at $p$, while a
compact subset contains only finitely many endpoints. This obstructs
[compact coherence](k1-space.md). Nevertheless [radiality](radial.md)
holds, and points in distinct spines can be joined by an
[injective path](injectively-path-connected.md) through the centre.
