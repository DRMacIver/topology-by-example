---
name: An initial segment of the lexicographic integer power with the upper topology
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UpperLexSegment.Space
  module: TopologyByExample.Spaces.UpperLexSegment
forms:
  subject: the upper lexicographic initial segment
---
## Definition

Let $L$ be the [lexicographic order on $\mathbb Z^{\omega_1}$](../lexicographic-integer-omega-one/index.md)
and put $A=\{x\in L:x\le 0\}$, where $0$ is the zero sequence.
Equip $A$ with the topology having as a base the **strict upper rays**
$$
R_a=\{x\in A:a<x\},\qquad a\in L.
$$
Every point belongs to some such ray, since decreasing its first
coordinate gives a smaller sequence. These rays are nested, so their
finite nonempty intersections are rays.

## Description

The space is [T₀](t0.md) with a [generic point](has-generic-point.md).
It is both a [$C$-space](c-space.md) and a [P-space](p-space.md).
The principal upper sets supply
[compact neighbourhoods](../../theorems/c-space-implies-locally-compact.md).
Nevertheless, there is
[no nonempty compact set of countable character](has-compact-set-of-countable-character.md).
