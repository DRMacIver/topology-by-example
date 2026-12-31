---
name: 'Selection at infinity for countably paracompact $\Delta$-spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.countably-paracompact, ~arg1.delta-set-space, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.countably-paracompact, ~arg1.delta-set-space, ~arg1.pointwise-countable-type, ~result.alpha-4, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.Alpha.onePoint_delta
lean_proof: >-
  ⟨fun c h ↦ (@TopologyByExample.Alpha.onePoint_delta X t c h).1,
  fun c h ↦ (@TopologyByExample.Alpha.onePoint_delta X t c h).2⟩
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[$\Delta$-space](../properties/delta-set-space.md). Write $X^*$ for
its [one-point compactification](../operators/one-point-compactification.md).

* If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), so is $X^*$.
* If $X$ is of [pointwise countable type](../properties/pointwise-countable-type.md)
  and $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then $X$ is
  [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

The $\Delta$ property passes to subspaces by restricting open
expansions of decreasing sequences with empty intersection. Thus
every countably compact subset of $X$ is
[compact](countably-compact-delta-set-space-imply-compact.md).
Apply the [closed subspace test](one-point-countably-compact-cover-test.md).
$\blacksquare$
