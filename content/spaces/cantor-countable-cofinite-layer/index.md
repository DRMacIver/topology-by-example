---
name: Cantor space with a countably infinite cofinite layer
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "TopologyByExample.CantorCountableLayer.nontrivial.to_nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.CantorCountableLayer.nontrivial}
lean:
  type: TopologyByExample.CantorCountableLayer.Space
  module: TopologyByExample.Spaces.CantorCountableLayer
forms:
  subject: Cantor space with a countably infinite cofinite layer
---
## Definition

Adjoin a disjoint copy $D$ of $\mathbb N$ to
[Cantor space](../cantor-set/index.md) $C=\{0,1\}^{\mathbb N}$.
A nonempty set $U$ is open if $U\cap C$ is open in $C$ and
$D\setminus U$ is finite. These conditions are preserved by nonempty
unions and by finite intersections, and the empty set is open.

## Description

The space is [hyperconnected](hyperconnected.md) and
[contains a Cantor set](contains-cantor-set.md), but admits a
[nontrivial countable partition into closed sets](sigma-connected.md).
