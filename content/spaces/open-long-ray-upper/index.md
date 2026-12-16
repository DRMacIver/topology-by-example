---
name: Closed-ray topology without a greatest element and with every countable set bounded above
aliases: [Closed-ray topology on the open long ray, Upper set topology on the open long ray]
family: closed-ray-topologies
hypothesis: [no-top, countable-bounded]
hypothesis_phrase: '$X$ has no greatest element and every countable subset of $X$ has an upper bound'
order: 3
witness: {X: TopologyByExample.OpenLongRay}
witness_proofs:
  countable-bounded: "fun _ hs ↦ TopologyByExample.OpenLongRay.bddAbove_of_countable hs"
example: 'the open long ray'
example_name: 'the closed-ray topology on the open long ray'
construction: base
conditions:
  - {condition: nontrivial, status: lean, lean: TopologyByExample.OpenLongRayUpper.nontrivial}
lean:
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
forms:
  subject: the closed-ray topology on an order without a greatest element in which every countable subset is bounded above
---
## Definition

Let $X$ be a linear order without a greatest element in which every countable
subset has an upper bound. Give $X$ the
[closed-ray topology](../../families/closed-ray-topologies/index.md).
An open set contains with each point $x$ all points greater than $x$.
The smallest open neighbourhood of $x$ is the ray $[x,\to)$.

For example, let $M$ be the ordered set of the [open long ray](../open-long-ray/index.md).
Its points are the pairs $(\alpha,t)$ with $\alpha$ a countable ordinal
and $0\le t<1$, omitting $(0,0)$. Order the pairs lexicographically,
comparing the ordinals first and then the real coordinates.

For any countable subset of $M$, choose a countable ordinal greater than
all the ordinal coordinates. The point at this ordinal with real coordinate
zero lies above the entire subset. In particular $M$ has no greatest element.

## Description

Every such space is [nonseparable](../../families/closed-ray-topologies/values/not-separable.md)
and [T₀](../../families/closed-ray-topologies/values/t0.md).
In the example $M$ the closed-ray topology gives a
[homogeneous space](homogeneous.md) that [fails to be T₁](t1.md),
yet [every homeomorphism has a fixed point](homeomorphism-fixed-point-property.md).
Thus $M$ [cannot be bihomogeneous](../../theorems/t0-bihomogeneous-implies-t1.md).
