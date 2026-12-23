---
name: Separation properties of private co-countable extensions
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty]
clauses:
  - [~result.t0, arg1.t0]
  - [~result.t0, arg2.t0]
  - [~arg1.t0, ~arg2.t0, result.t0]
  - [~result.t1, arg1.t1]
  - [~result.t1, arg2.t1]
  - [~arg1.t1, ~arg2.t1, result.t1]
  - [~result.t2, arg1.t2]
  - [~result.t2, arg2.t2]
  - [~arg1.t2, ~arg2.t2, result.t2]
  - [~result.kc-space, arg1.kc-space]
  - [~result.kc-space, arg2.kc-space]
  - [~arg1.kc-space, ~arg2.kc-space, result.kc-space]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.t2Space_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.PrivateCocountableExtension.t0Space_iff.mp h).1,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.t0Space_iff.mp h).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.t0Space_iff.mpr ⟨h, k⟩,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.t1Space_iff.mp h).1,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.t1Space_iff.mp h).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.t1Space_iff.mpr ⟨h, k⟩,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.t2Space_iff.mp h).1,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.t2Space_iff.mp h).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.t2Space_iff.mpr ⟨h, k⟩,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.kcSpace_iff.mp h).1,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.kcSpace_iff.mp h).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.kcSpace_iff.mpr ⟨h, k⟩⟩
---
## Statement

Let $X$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md) $P(X,N)$ is
[T₀](../properties/t0.md) if and only if $X$ and $N$ are. The same holds for [T₁](../properties/t1.md), for
[Hausdorff](../properties/t2.md) and for [KC](../properties/kc-space.md) spaces.

## Proof

All four properties are hereditary, and $X$ and $N$ embed in $P(X,N)$. Conversely, suppose that $X$ and $N$ have the
property.

*T₀, T₁ and KC.* The space $P(X,N)$ is a [subspace](../operators/private-cocountable-extension.md) of the co-countable
extension $C(X,N)$, which [has the property](cocountable-extension-separation.md).

*Hausdorff.* Let $\pi$ be the [projection](../operators/private-cocountable-extension.md) onto $X$. Two points with
different images under $\pi$ have disjoint neighbourhoods, namely the preimages of disjoint open subsets of $X$. If
two points have the same image, then at least one of them lies in a copy. This copy is open and closed. So it
separates the two points if the other point does not lie in it. Otherwise the points have disjoint neighbourhoods in
the copy. $\blacksquare$
