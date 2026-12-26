---
name: Retracts, limits and homogeneity of a double cofinite-point extension
kind: transfer
operator: double-cofinite-point
clauses:
  - [~result.closed-retracts, arg1.finite]
  - [~result.unique-sequential-limits, arg1.finite]
  - [~arg1.t2, ~result.homogeneous, arg1.finite]
status: lean
lean: TopologyByExample.CofinitePoint.Double.not_closedRetracts
lean_proof: >-
  ⟨fun h ↦ Classical.byContradiction fun hn ↦ by
  have : Infinite X := ⟨hn⟩;
  exact TopologyByExample.CofinitePoint.Double.not_closedRetracts h,
  fun h ↦ Classical.byContradiction fun hn ↦ by
  have : Infinite X := ⟨hn⟩;
  exact TopologyByExample.CofinitePoint.Double.not_unique h,
  fun _ h ↦ Classical.byContradiction fun hn ↦ by
  have : Infinite X := ⟨hn⟩;
  exact TopologyByExample.CofinitePoint.Double.not_homogeneous h⟩
---
## Statement

Let $X$ be an infinite space. Its
[double cofinite-point extension](../operators/double-cofinite-point.md)
has a [retract that is not closed](../properties/closed-retracts.md) and
a [sequence with two limits](../properties/unique-sequential-limits.md).
If $X$ is [Hausdorff](../properties/t2.md), the extension is not
[homogeneous](../properties/homogeneous.md).

## Proof

Let $p$ and $q$ be the added points.

*Retracts.* Send $q$ to $p$ and fix every other point. The preimage of an
open set containing $p$ has open trace on $X$ and finite complement, and
an open set of the image that omits $p$ is open in the whole extension.
So this is a continuous retraction, and its image omits only $q$. The
image is not closed, since every neighbourhood of $q$ is cofinite and
therefore meets the infinite set $X$.

*Sequences.* A neighbourhood of either added point misses only finitely
many terms of an injective sequence in $X$. Such a sequence therefore
converges to both $p$ and $q$.

*Homogeneity.* Every neighbourhood of $p$ is cofinite. If $X$ is
Hausdorff, two of its points have disjoint open neighbourhoods. Since
$X$ is infinite, one of these has infinite complement, and it is open in
the extension. No homeomorphism takes $p$ to its point. $\blacksquare$
