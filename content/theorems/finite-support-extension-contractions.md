---
name: Contractibility criteria for finite support extensions
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.totally-separated, ~result.semilocally-contractible, arg1.discrete]
  - [~arg1.discrete, result.contractible]
  - [~arg1.discrete, result.locally-contractible]
status: lean
lean: TopologyByExample.FiniteSupportExtension.contractible_iff
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.discrete_of_semiContractible,
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.contractible_iff.mpr h,
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.localContractible_of_discrete⟩
---
## Statement

For a [totally separated](../properties/totally-separated.md) space $X$
the following are equivalent.

* $X$ is [discrete](../properties/discrete.md).
* Its [finite support extension](../operators/finite-support-extension.md)
  $F(X)$ is [contractible](../properties/contractible.md).
* $F(X)$ is [locally contractible](../properties/locally-contractible.md).
* $F(X)$ is [semilocally contractible](../properties/semilocally-contractible.md).

## Proof

If $X$ is discrete, an original point is open by itself. At $v_A$
the smallest neighbourhood consists of the points supported in $A$.
It contracts to $v_A$ by [specialisation](specialization-relative-homotopy.md).
These neighbourhoods are finite, so the identity of $F(X)$ is
[nullhomotopic](finite-support-extension-locally-finite-images.md).

Either contractibility or local contractibility gives semilocal
contractibility by restricting a contraction or composing it with
the inclusion. Conversely, if the inclusion of some neighbourhood
of $x\in X$ in $F(X)$ contracts, the
[same test](finite-support-extension-locally-finite-images.md) gives
a smaller neighbourhood with finite image. Its trace on $X$ is a
finite neighbourhood of $x$. Since singletons in $X$ are closed,
$x$ is isolated. $\blacksquare$
