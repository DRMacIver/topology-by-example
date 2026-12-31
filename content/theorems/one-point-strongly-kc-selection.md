---
name: 'Selection at infinity in a strongly KC one-point compactification'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.strongly-kc, ~arg1.countably-paracompact, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~result.strongly-kc, ~arg1.normal, ~arg1.r0, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~result.strongly-kc, ~arg1.countably-paracompact, ~arg1.pointwise-countable-type, ~result.alpha-4, arg1.weakly-locally-compact]
  - [~result.strongly-kc, ~arg1.normal, ~arg1.r0, ~arg1.pointwise-countable-type, ~result.alpha-4, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.Alpha.onePoint_strongKC
lean_proof: >-
  ⟨fun h c ↦ (@TopologyByExample.Alpha.onePoint_strongKC X t h (.inl c)).1,
  fun h n r ↦ (@TopologyByExample.Alpha.onePoint_strongKC X t h (.inr ⟨n, r⟩)).1,
  fun h c ↦ (@TopologyByExample.Alpha.onePoint_strongKC X t h (.inl c)).2,
  fun h n r ↦ (@TopologyByExample.Alpha.onePoint_strongKC X t h (.inr ⟨n, r⟩)).2⟩
---
## Statement

Suppose the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ of $X$ is [strongly KC](../properties/strongly-kc.md).
Assume $X$ is either [countably paracompact](../properties/countably-paracompact.md)
or both [normal](../properties/normal.md) and [$R_0$](../properties/r0.md).

* If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), so is $X^*$.
* If $X$ is of [pointwise countable type](../properties/pointwise-countable-type.md)
  and $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then $X$ is
  [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

A countably compact subset of $X$ is countably compact in $X^*$
and hence closed there. It is therefore compact, since $X^*$ is
compact. This gives the hypothesis of the
[closed subspace test](one-point-countably-compact-cover-test.md).
$\blacksquare$
