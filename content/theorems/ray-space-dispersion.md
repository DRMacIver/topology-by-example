---
name: Countable dispersion sets in ray spaces
kind: transfer
operator: ray-resolution
clauses:
  - [~arg1.countable, ~result.k3-space, result.has-countable-dispersion-set]
  - [~result.has-countable-dispersion-set, arg1.countable]
  - [~result.has-countable-dispersion-set, result.k3-space]
status: lean
lean: TopologyByExample.RaySpace.countableDispersion_iff
lean_proof: >-
  ⟨fun h k ↦ TopologyByExample.RaySpace.countableDispersion_iff.mpr ⟨h, k⟩,
  fun h ↦ (TopologyByExample.RaySpace.countableDispersion_iff.mp h).1,
  fun h ↦ (TopologyByExample.RaySpace.countableDispersion_iff.mp h).2⟩
---
## Statement

The [ray space](../operators/ray-resolution.md) $R(X)$ has a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
if and only if $X$ is [countable](../properties/countable.md)
and $R(X)$ is a [$k_3$-space](../properties/k3-space.md).

## Proof

*Constructing a dispersion set.* Delete all points of rational height,
a countable set when $X$ is countable. Let $S$ be a nonempty
connected subset of the remainder. By the
[chain criterion](ray-space-compact-tests.md) the labels occurring
in $S$ have a maximal element $p$. On $S$ take height on ray $p$
and zero elsewhere. This function is continuous. At a point on ray
$p$ no higher label occurs in $S$, and at any other point a small
bound in a basic neighbourhood makes the values arbitrarily small.

Its image is connected, contains a positive value and omits every
positive rational number. Hence it consists of one positive value,
so $S$ is a singleton.

*Consequences of a countable dispersion set $D$.* Each ray must
meet $D$, since a whole ray is connected and has more than one
point. Thus there are only countably many labels. If
$p_0<p_1<\cdots$, choose a point outside $D$ on ray $p_n$ at a
height between zero and $1/(n+1)$. This sequence converges to each
of its terms. Every nonempty relatively open set in its range
contains a tail, so the range cannot be split into disjoint
nonempty relatively open sets. This contradicts the defining
property of $D$. The chain criterion now gives the $k_3$ condition.
$\blacksquare$
