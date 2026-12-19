---
name: Branching reverse long rational ray
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchingRay.Space TopologyByExample.BranchingRay.Long
  module: TopologyByExample.Spaces.CountableActionsTreeExamples
forms:
  subject: the branching reverse long rational ray
---
## Definition

Order $\omega_1\times([0,1)\cap\mathbb Q)$ lexicographically, comparing
ordinals first. Delete the least element $(0,0)$ and reverse the order
to obtain the set $L$ of heights.
A point consists of a height $t\in L$ and a history $f:L\to\mathbb R$.
Require $f(i)=0$ for all $i\ge t$ and for all sufficiently small $i$.

Write $(t,f)<(u,g)$ when $t<u$ and $f(i)=g(i)$ for all $i<t$.
Take as a base the strict upper cones $C(x)=\{y:x<y\}$.
Every point has predecessors, and any two predecessors of the same
point are comparable, so these sets do form a base.

## Description

Each cone supports [homeomorphisms](strongly-locally-homogeneous.md)
taking any of its points to any other. The branching allows two
compact-open tests to prescribe the image of a point, which makes
[both group operations continuous](compact-open-homeo-group.md).
Countable suprema of ordinal indices force
[every homeomorphism to have a fixed point](homeomorphism-fixed-point-property.md).
