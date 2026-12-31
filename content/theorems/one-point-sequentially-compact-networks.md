---
name: 'Networks and diagonal conditions giving sequential compactness at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.locally-countable-network, result.sequentially-compact]
  - [~arg1.gdelta-diagonal, result.sequentially-compact]
  - [~arg1.sigma-locally-finite-network, result.sequentially-compact]
  - [~arg1.gdelta-space, result.sequentially-compact]
  - [~arg1.compact-sets-countable, result.sequentially-compact]
  - [~arg1.countable-closed-pseudocharacter, result.sequentially-compact]
status: lean
lean: TopologyByExample.OnePointTests.seqCompact_of_compactHL
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.OnePointTests.seqCompact_network X t (.inl h),
  fun h ↦ @TopologyByExample.OnePointTests.seqCompact_network X t (.inr h),
  fun h ↦ @TopologyByExample.OnePointTests.seqCompact_of_lindelof X t (.inl h),
  fun h ↦ @TopologyByExample.OnePointTests.seqCompact_of_lindelof X t (.inr (.inl h)),
  fun h ↦ @TopologyByExample.OnePointTests.seqCompact_of_lindelof X t (.inr (.inr h)),
  fun h ↦ @TopologyByExample.OnePointTests.seqCompact_of_closed_points X t h⟩
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of $X$ is [sequentially compact](../properties/sequentially-compact.md)
if any of the following holds.

- $X$ [locally has a countable network](../properties/locally-countable-network.md).
- $X$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).
- $X$ has a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).
- $X$ is a [$G_\delta$-space](../properties/gdelta-space.md).
- [All compact subsets of $X$ are countable](../properties/compact-sets-countable.md).
- $X$ has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).

## Proof

By the [closed compact subspace test](one-point-sequentially-compact-subspace-test.md)
it suffices to prove sequential compactness for each closed compact
$K\subseteq X$.

Under the first three hypotheses $K$ has a countable network. Use
[the Lindelöf condition](locally-countable-network-lindelof-implies-countable-network.md),
[the diagonal condition on compact sets](compact-subspace-diagonal-network.md)
or [the $\sigma$-locally finite network condition](countably-compact-sigma-locally-finite-network-implies-countable-network.md),
respectively. Thus $K$ is
[hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
This also holds for a [compact $G_\delta$-space](gdelta-space-lindelof-implies-hereditarily-lindelof.md)
or a countable space. In each case $K$ is therefore
[sequentially compact](compact-hereditarily-lindelof-implies-sequentially-compact.md).

Under the last hypothesis $K$ is
[first countable](countably-compact-countable-closed-pseudocharacter-imply-first-countable.md),
so a cluster point of any sequence is a subsequential limit.
$\blacksquare$
