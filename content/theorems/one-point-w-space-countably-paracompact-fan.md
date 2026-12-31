---
name: 'Local relative compactness of countably paracompact W-spaces from fan tightness at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.countably-paracompact, ~arg1.submetacompact, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.countably-paracompact, ~arg1.meta-lindelof, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.countably-paracompact, ~arg1.van-douwen-d-space, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.countably-paracompact, ~arg1.delta-set-space, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.countably-paracompact, ~arg1.nodec, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.countably-paracompact, ~arg1.gdelta-diagonal, arg1.locally-relatively-compact]
status: lean
lean: TopologyByExample.WSpace.relative_fan_cp
lean_proof: >-
  ⟨@TopologyByExample.WSpace.relative_fan_submeta X t,
  @TopologyByExample.WSpace.relative_fan_meta X t,
  @TopologyByExample.WSpace.relative_fan_dSpace X t,
  @TopologyByExample.WSpace.relative_fan_delta X t,
  @TopologyByExample.WSpace.relative_fan_nodec X t,
  @TopologyByExample.WSpace.relative_fan_diagonal X t⟩
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[$W$-space](../properties/w-space.md) whose
[one-point compactification](../operators/one-point-compactification.md)
has [countable fan tightness](../properties/countable-fan-tightness.md).
Then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
if it is [submetacompact](../properties/submetacompact.md),
[meta-Lindelöf](../properties/meta-lindelof.md),
a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md),
a [$\Delta$-space](../properties/delta-set-space.md)
or [nodec](../properties/nodec.md), or has a
[$G_\delta$-diagonal](../properties/gdelta-diagonal.md).

## Proof

The [closure of a compact set](countably-paracompact-compact-closure-countably-compact.md)
is countably compact. Each additional condition makes closed countably
compact sets compact. For [submetacompact spaces](one-point-submetacompact-selection.md)
and [meta-Lindelöf spaces](one-point-meta-lindelof-selection.md)
one restricts refinements to the closed subspace. In a
[D-space](one-point-van-douwen-d-space-selection.md) one uses finite
closed discrete kernels. In the remaining cases apply the compactness
criterion for [$\Delta$-spaces](countably-compact-delta-set-space-imply-compact.md),
[nodec spaces](nodec-countably-compact-imply-compact.md)
or [spaces with a $G_\delta$-diagonal](countably-compact-gdelta-diagonal-implies-compact.md)
to the closed subspace. The [fan tightness test](one-point-w-space-fan-test.md)
now applies. $\blacksquare$
