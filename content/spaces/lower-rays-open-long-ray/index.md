---
name: Initial-segment topology on the open long ray
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LowerLongRay"
  module: TopologyByExample.Spaces.LowerLongRay
forms:
  subject: the initial-segment topology on the open long ray
---
## Definition

Let $M$ be the [open long ray](../open-long-ray/index.md) with its linear order. A set $U\subseteq M$ is
a *lower set* if with each of its points it contains every smaller point. The open sets of the
**initial-segment topology** on $M$ are the lower sets. Unions and arbitrary intersections of lower
sets are lower sets, so this is a topology.

For $x\in M$ the ray $(\leftarrow,x]=\{y\in M:y\le x\}$ is the smallest open set containing $x$. The
closure of $\{x\}$ is $[x,\to)=\{y\in M:y\ge x\}$.

*Homeomorphisms are order automorphisms.* A homeomorphism $h$ carries the smallest open neighbourhood
of $x$ onto that of $h(x)$, so $h((\leftarrow,x])=(\leftarrow,h(x)]$ and hence $y\le x$ if and only if
$h(y)\le h(x)$. Conversely an order automorphism and its inverse carry lower sets to lower sets, so an
order automorphism is a homeomorphism.

## Description

This is the [closed-ray topology](../../families/closed-ray-topologies/index.md) of the reversed order.
Its open sets form a chain, so the space is [hereditarily connected](hereditarily-connected.md). It is
[T₀](t0.md), [homogeneous](homogeneous.md), and
[every homeomorphism has a fixed point](homeomorphism-fixed-point-property.md). No point of $M$ is
closed, and [bihomogeneous T₀ spaces are T₁](../../theorems/t0-bihomogeneous-implies-t1.md), so the space is not
bihomogeneous.

The points $r_n=(0,2^{-(n+1)})$, $n\in\mathbb N$, form a countable dense set. The countable dense sets do not all look alike,
since some have a greatest element and others do not, so the space is
[not countable dense homogeneous](countable-dense-homogeneous.md). The
[open long ray with its upper sets as open sets](../open-long-ray-upper/index.md) is homogeneous as well.
