---
name: Co-countable ultrafilter topology on the reals
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UltrafilterReals"
  module: TopologyByExample.Spaces.UltrafilterOpens
forms:
  subject: the co-countable ultrafilter topology on the reals
---
## Definition

The subsets of $\mathbb R$ with countable complement form a family that does not contain $\varnothing$ and is closed under
supersets and finite intersections. So it is contained in an
[ultrafilter](../../glossary/filter-and-ultrafilter.md) $p$ on $\mathbb R$. Fix such an ultrafilter. The space $X$ is the set
$\mathbb R$ whose open sets are $\varnothing$ and the members of $p$. This is a topology, since $p$ is closed under finite
intersections and supersets.

A set that belongs to $p$ is uncountable, since the complement of a countable set belongs to $p$. All countable sets
are closed.

*Permutations of countable support.* Let $h$ be a permutation of $\mathbb R$ that fixes all points outside a countable
set $C$. For a nonempty open set $U$ the set $h^{-1}(U)$ contains $U\setminus C\in p$, so it is open. The same applies to $h^{-1}$, so
$h$ is a homeomorphism.

## Description

Any two nonempty open sets meet, so the space is [hyperconnected](hyperconnected.md). It is T₁, as finite sets are closed, and
[all its compact subsets are finite](anticompact.md). It is [not separable](separable.md).

Transpositions of two points are homeomorphisms, which makes the space
[strongly locally homogeneous](strongly-locally-homogeneous.md). Yet
[every homeomorphism has a fixed point](homeomorphism-fixed-point-property.md), because for a map without fixed points
there is a colouring with finitely many colours in which every point and its image have different colours. There are [homeomorphisms of infinite
order](torsion-homeomorphism-group.md), and [inversion of homeomorphisms is not continuous in the compact-open
topology](compact-open-homeo-group.md). The [free ultrafilter topology](../free-ultrafilter-topology/index.md) is a countable
space of the same kind.
