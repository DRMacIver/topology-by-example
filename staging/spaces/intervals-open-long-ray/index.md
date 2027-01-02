---
name: Intervals of the open long ray
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.IntervalLongRay"
  module: TopologyByExample.Spaces.IntervalPoset.Space
forms:
  subject: the space of intervals of the open long ray
---
## Definition

Let $M$ be the [open long ray](../open-long-ray/index.md) with its linear order. The points of $X$ are the
intervals $[a,b]$ with $a<b$ in $M$, ordered by inclusion:
$$
[a,b]\le[a',b']\iff a'\le a\text{ and }b\le b'.
$$
The open sets of $X$ are the *lower sets*, the sets that contain with each interval all smaller
intervals. Unions and arbitrary intersections of lower sets are lower sets, so this is a topology. The
smallest open set containing $A\in X$ is ${\downarrow}A=\{B\in X:B\le A\}$.

*Homeomorphisms are order automorphisms.* A homeomorphism $F$ of $X$ carries ${\downarrow}A$ onto
${\downarrow}F(A)$, so it is an automorphism of the ordered set $X$. Conversely every automorphism of the
ordered set and its inverse carry lower sets to lower sets. An order automorphism $e$ of $M$ induces
the homeomorphism $[a,b]\mapsto[e(a),e(b)]$.

## Description

The space is [T₀](t0.md), [not T₁](t1.md), [connected](connected.md) and [not separable](separable.md).
[All its homeomorphisms are induced by order automorphisms of the ray](results/automorphisms.md). They act
[transitively on the intervals](homogeneous.md), and
[each of them fixes an interval](homeomorphism-fixed-point-property.md).

The space is [not strongly locally homogeneous](strongly-locally-homogeneous.md). Its homeomorphism group
[is a topological group in the compact-open topology](compact-open-homeo-group.md), because three
inequalities suffice to fix an interval. The ray itself with its
[lower sets as open sets](../lower-rays-open-long-ray/index.md) is homogeneous too, but it is hereditarily
connected, and
[a hereditarily connected T₀ space with a compact-open topological homeomorphism group is rigid](../../theorems/compact-open-homeo-group-hereditarily-connected-t0-implies-rigid.md).
