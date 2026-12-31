---
name: 'Selection in the sequential one-point compactification of an $R_1$ space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.sequential, ~arg1.r1, ~arg1.countably-paracompact, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~result.sequential, ~arg1.r1, ~arg1.normal, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~result.sequential, ~arg1.r1, ~arg1.countably-paracompact, ~arg1.pointwise-countable-type, ~result.alpha-4, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.Alpha.onePoint_sequential_test
lean_proof: >-
  ⟨fun s r c ↦ (@TopologyByExample.Alpha.onePoint_sequential_test X t s r (.inl c)).1,
  fun s r n ↦ (@TopologyByExample.Alpha.onePoint_sequential_test X t s r (.inr n)).1,
  fun s r c ↦ (@TopologyByExample.Alpha.onePoint_sequential_test X t s r (.inl c)).2⟩
---
## Statement

Let $X$ be [$R_1$](../properties/r1.md) with
[sequential](../properties/sequential.md)
[one-point compactification](../operators/one-point-compactification.md)
$X^*$. Suppose $X$ is [countably paracompact](../properties/countably-paracompact.md)
or [normal](../properties/normal.md).

* If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), so is $X^*$.
* If $X$ is of [pointwise countable type](../properties/pointwise-countable-type.md)
  and $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then $X$ is
  [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Every closed countably compact subset of $X$ is
[compact](one-point-r1-sequential-closed-countably-compact.md).
Since $R_1$ implies [$R_0$](r1-implies-r0.md), both conclusions follow
from the [closed subspace test](one-point-countably-compact-cover-test.md).
In the normal case the second assertion also follows from
[regularity](one-point-alpha-4-regular-sequential.md). $\blacksquare$
