---
name: 'Selection at infinity for countably paracompact nodec spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.countably-paracompact, ~arg1.nodec, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.countably-paracompact, ~arg1.nodec, ~arg1.pointwise-countable-type, ~result.alpha-4, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.Alpha.onePoint_nodec
lean_proof: >-
  ⟨fun c h ↦ (@TopologyByExample.Alpha.onePoint_nodec X t c h).1,
  fun c h ↦ (@TopologyByExample.Alpha.onePoint_nodec X t c h).2⟩
---
## Statement

Let $X$ be [countably paracompact](../properties/countably-paracompact.md)
and [nodec](../properties/nodec.md). Write $X^*$ for
its [one-point compactification](../operators/one-point-compactification.md).

* If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), so is $X^*$.
* If $X$ is of [pointwise countable type](../properties/pointwise-countable-type.md)
  and $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then $X$ is
  [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

A nowhere dense subset of a subspace remains nowhere dense in $X$,
so every subspace is nodec. Thus countably compact subspaces are
[compact](nodec-countably-compact-imply-compact.md).
Apply the [closed subspace test](one-point-countably-compact-cover-test.md).
$\blacksquare$
