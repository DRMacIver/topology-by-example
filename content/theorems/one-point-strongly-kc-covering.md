---
name: 'Covering properties that preserve strong KC at infinity over a $k_1$-space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.strongly-kc, arg1.strongly-kc]
  - [~arg1.strongly-kc, ~arg1.k1-space, ~arg1.submetacompact, result.strongly-kc]
  - [~arg1.strongly-kc, ~arg1.k1-space, ~arg1.meta-lindelof, result.strongly-kc]
  - [~arg1.strongly-kc, ~arg1.k1-space, ~arg1.van-douwen-d-space, result.strongly-kc]
  - [~arg1.strongly-kc, ~arg1.k1-space, ~arg1.dieudonne-complete, result.strongly-kc]
status: lean
lean: TopologyByExample.OnePointTests.strong_closed_iff
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.OnePointTests.strong_of_onePoint X t h,
  fun h k s ↦ @TopologyByExample.OnePointTests.strong_submeta X t h k s,
  fun h k m ↦ @TopologyByExample.OnePointTests.strong_meta X t h k m,
  fun h k d ↦ @TopologyByExample.OnePointTests.strong_d X t h k d,
  fun h k c ↦ @TopologyByExample.OnePointTests.strong_dieudonne X t h k c⟩
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [strongly KC](../properties/strongly-kc.md), so is $X$.

Conversely, suppose $X$ is a strongly KC [$k_1$-space](../properties/k1-space.md).
Then $X^*$ is strongly KC whenever $X$ is
[submetacompact](../properties/submetacompact.md),
[meta-Lindelöf](../properties/meta-lindelof.md),
[a D-space](../properties/van-douwen-d-space.md) or
[Dieudonné complete](../properties/dieudonne-complete.md).

## Proof

The first assertion follows by passing to a subspace. For the converse,
apply the [closed subspace test](one-point-strongly-kc-closed-test.md).
Each of the four conditions passes to closed subspaces. A countably
compact space is compact under
[submetacompactness](countably-compact-submetacompact-implies-compact.md),
[meta-Lindelöfness](countably-compact-meta-lindelof-implies-compact.md),
[the D-space property](van-douwen-d-space-limit-point-compact-implies-compact.md)
or [Dieudonné completeness](countably-compact-dieudonne-complete-implies-compact.md).
$\blacksquare$
