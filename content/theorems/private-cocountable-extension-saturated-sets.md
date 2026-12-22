---
name: Compact saturated sets in private co-countable extensions
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty]
clauses:
  - [~result.coherent, arg1.coherent]
  - [~result.coherent, arg2.coherent]
  - [~arg1.coherent, ~arg2.coherent, result.coherent]
  - [~result.well-filtered, arg1.well-filtered]
  - [~result.well-filtered, arg2.well-filtered]
  - [~arg1.well-filtered, ~arg2.well-filtered, result.well-filtered]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.wellFilteredSpace_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.PrivateCocountableExtension.coherentSpace_iff.mp h).1,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.coherentSpace_iff.mp h).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.coherentSpace_iff.mpr ⟨h, k⟩,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.wellFilteredSpace_iff.mp h).1,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.wellFilteredSpace_iff.mp h).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.wellFilteredSpace_iff.mpr ⟨h, k⟩⟩
---
## Statement

Let $X$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md) $P(X,N)$ is
[coherent](../properties/coherent.md) if and only if $X$ and $N$ are. It is
[well-filtered](../properties/well-filtered.md) if and only if $X$ and $N$ are.

## Proof

A set is *saturated* if it is an intersection of open sets.

*Subspaces.* Let $Z$ be a subspace of a space $Y$ such that $Z$ is an intersection of open sets. If $S\subseteq Z$ is
saturated in $Z$, then $S$ is saturated in $Y$. So compact saturated subsets of $Z$ are compact and saturated in $Y$,
and the open subsets of $Z$ are the traces of open subsets of $Y$. Hence coherence and well-filteredness pass from $Y$
to $Z$.

*From $P(X,N)$ to $X$ and $N$.* Every copy of $N$ is open, and $X$ is the intersection of the complements of the
copies. These complements are [open](../operators/private-cocountable-extension.md).

*From $X$ and $N$ to $P(X,N)$.* The co-countable extension $C(X,N)$ [has the
property](cocountable-extension-saturated-sets.md). Its subspace $P(X,N)$ is the intersection of the complements of
the free copies, and these complements are [open](../operators/cocountable-extension.md). $\blacksquare$
