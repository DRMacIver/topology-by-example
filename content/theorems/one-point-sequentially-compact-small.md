---
name: 'Four conditions making the one-point compactification sequentially compact'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.ultraconnected, result.sequentially-compact]
  - [~arg1.no-infinite-discrete-subspace, result.sequentially-compact]
  - [~arg1.rothberger, result.sequentially-compact]
  - [~arg1.c-space, result.sequentially-compact]
status: lean
lean: TopologyByExample.OnePointTests.seqCompact_iff
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.OnePointTests.seqCompact_ultra X t h,
  fun h ↦ @TopologyByExample.OnePointTests.seqCompact_finite X t h,
  fun h ↦ @TopologyByExample.OnePointTests.seqCompact_rothberger X t h,
  fun h ↦ @TopologyByExample.OnePointTests.seqCompact_cspace X t h⟩
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of $X$ is [sequentially compact](../properties/sequentially-compact.md)
whenever $X$ is [ultraconnected](../properties/ultraconnected.md),
has [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md),
is [Rothberger](../properties/rothberger.md) or is a
[$C$-space](../properties/c-space.md).

## Proof

Use the [closed compact subspace test](one-point-sequentially-compact-subspace-test.md).
The first three conditions pass to closed subspaces. A compact subspace
with one of these conditions is sequentially compact by
[ultraconnectedness](ultraconnected-countably-compact-implies-sequentially-compact.md),
[finiteness of discrete subspaces](no-infinite-discrete-subspace-countably-compact-imply-sequentially-compact.md)
or [the Rothberger property](rothberger-countably-compact-imply-sequentially-compact.md).

For a $C$-space take a sequence in a closed compact subset $K$ and
a cluster point $x\in K$. There is some $y\in X$ such that $x$ lies
in the interior of $\uparrow y$, the intersection of all open
neighbourhoods of $y$. In particular $y\in\overline{\{x\}}\subseteq K$.
Infinitely many terms lie in $\uparrow y$. This subsequence converges
to $y$. $\blacksquare$
