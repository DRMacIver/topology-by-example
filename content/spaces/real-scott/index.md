---
name: Scott topology on the real line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RealScottSpace
  module: TopologyByExample.Spaces.DomainTheorySpaces
forms:
  subject: the Scott topology on the real line
---
## Definition

The set $\mathbb{R}$ of real numbers equipped with the upper-ray topology whose nontrivial open sets are the open upward rays $(a, \infty)$ for $a \in \mathbb{R}$, which coincides with the Scott topology of the usual order on $\mathbb{R}$.

## Description

Every open ray $(a, \infty)$ is the union of the compact upper sets $[b, \infty)$ for $b > a$, making the space a [C-space](c-space.md) that carries its [Scott topology](scott.md). It is [coherent](coherent.md) and [second countable](second-countable.md), with the rational rays $(q, \infty)$ forming a countable base. No nonempty open set has a least element, so it has [no base of compact open sets](compact-open-basis.md) and is not a B-space; the unbounded chain $\mathbb{R}$ has no supremum, so it is [not a d-space](d-space.md), [not compact](compact.md), and [not Baire](baire.md). It is [T₀](t0.md), [not $T_D$](t-d.md), and [uncountable](countable.md).
