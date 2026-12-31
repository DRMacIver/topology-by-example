---
name: 'Sequential compactness at infinity from hereditary paracompactness, monotone normality and related conditions'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.hereditarily-paracompact, result.sequentially-compact]
  - [~arg1.monotonically-normal, result.sequentially-compact]
  - [~arg1.hereditarily-realcompact, result.sequentially-compact]
  - [~arg1.p-space, result.sequentially-compact]
  - [~arg1.nodec, result.sequentially-compact]
status: lean
lean: TopologyByExample.OnePointTests.seqCompact_iff
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.OnePointTests.seqCompact_hp X t h,
  fun h ↦ @TopologyByExample.OnePointTests.seqCompact_monotone X t h,
  fun h ↦ @TopologyByExample.OnePointTests.seqCompact_real X t h,
  fun h ↦ @TopologyByExample.OnePointTests.seqCompact_p X t h,
  fun h ↦ @TopologyByExample.OnePointTests.seqCompact_nodec X t h⟩
---
## Statement

If $X$ is [hereditarily paracompact](../properties/hereditarily-paracompact.md),
[monotonically normal](../properties/monotonically-normal.md),
[hereditarily realcompact](../properties/hereditarily-realcompact.md),
[a P-space](../properties/p-space.md) or [nodec](../properties/nodec.md),
its [one-point compactification](../operators/one-point-compactification.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Apply the [closed compact subspace test](one-point-sequentially-compact-subspace-test.md).
Each property passes to closed compact subspaces. Such a subspace
is sequentially compact by
[hereditary paracompactness](countably-compact-hereditarily-paracompact-implies-sequentially-compact.md),
[monotone normality](monotonically-normal-countably-compact-imply-sequentially-compact.md),
[the P-space condition](countably-compact-p-space-implies-sequentially-compact.md)
or [the nodec condition](nodec-countably-compact-imply-sequentially-compact.md).
In the hereditarily realcompact case the compact subspace is
[Fréchet–Urysohn](hereditarily-realcompact-pointwise-countable-type-frechet.md),
since the entire subspace witnesses pointwise countable type.
It is therefore [sequential](frechet-urysohn-implies-sequential.md)
and, by compactness,
[sequentially compact](sequential-countably-compact-implies-sequentially-compact.md).
$\blacksquare$
