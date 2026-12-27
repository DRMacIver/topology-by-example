---
name: 'When a one-point Lindelöf extension is Hausdorff'
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~result.t2, arg1.t2]
  - [~result.t2, arg1.locally-countable]
  - [~arg1.regular, ~arg1.t2, ~arg1.locally-countable, result.t2]
status: lean
lean: TopologyByExample.LindelofExtension.t2_of_locallyCountable
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.LindelofExtension.t2_of_extension,
  fun _ ↦ TopologyByExample.LindelofExtension.locallyCountable_of_t2,
  fun _ _ _ ↦ TopologyByExample.LindelofExtension.t2_of_locallyCountable⟩
---
## Statement

If the [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
$L(X)$ is [Hausdorff](../properties/t2.md), then $X$ is Hausdorff and
[locally countable](../properties/locally-countable.md).
Conversely, these two conditions suffice when $X$ is
[regular](../properties/regular.md).

## Proof

If $L(X)$ is Hausdorff, the subspace $X$ is Hausdorff. Given $x\in X$, take
disjoint open neighbourhoods of $x$ and $\infty$. The first is countable
since the second has countable complement.

Conversely, if $X$ is regular, Hausdorff and locally countable, two old
points have disjoint open neighbourhoods in $X$, hence also in $L(X)$.
For an old point $x$ shrink a countable neighbourhood to a closed
neighbourhood $C$ inside it. The interior of $C$ and the complement
of $C$ in $L(X)$ separate $x$ and $\infty$. $\blacksquare$
