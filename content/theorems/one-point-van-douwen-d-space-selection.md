---
name: 'Selection at infinity for D-spaces under countable paracompactness or normality'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.van-douwen-d-space, ~arg1.countably-paracompact, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.van-douwen-d-space, ~arg1.normal, ~arg1.r0, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.van-douwen-d-space, ~arg1.countably-paracompact, ~arg1.pointwise-countable-type, ~result.alpha-4, arg1.weakly-locally-compact]
  - [~arg1.van-douwen-d-space, ~arg1.normal, ~arg1.r0, ~arg1.pointwise-countable-type, ~result.alpha-4, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.Alpha.onePoint_d
lean_proof: >-
  ⟨fun h c ↦ (@TopologyByExample.Alpha.onePoint_d X t h (.inl c)).1,
  fun h n r ↦ (@TopologyByExample.Alpha.onePoint_d X t h (.inr ⟨n, r⟩)).1,
  fun h c ↦ (@TopologyByExample.Alpha.onePoint_d X t h (.inl c)).2,
  fun h n r ↦ (@TopologyByExample.Alpha.onePoint_d X t h (.inr ⟨n, r⟩)).2⟩
---
## Statement

Let $X$ be a [D-space](../properties/van-douwen-d-space.md) that is either
[countably paracompact](../properties/countably-paracompact.md) or
both [normal](../properties/normal.md) and [$R_0$](../properties/r0.md).
Write $X^*$ for its [one-point compactification](../operators/one-point-compactification.md).

* If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), so is $X^*$.
* If $X$ is of [pointwise countable type](../properties/pointwise-countable-type.md)
  and $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then $X$ is
  [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Let $F$ be a closed subspace. Extend any open neighbourhood
assignment on $F$ to $X$ by lifting the assigned sets to open
sets of $X$ and assigning $X\setminus F$ at every point off $F$.
A closed discrete kernel restricts to such a kernel on $F$.
Consequently $F$ is a D-space and is
[compact](van-douwen-d-space-limit-point-compact-implies-compact.md)
if it is countably compact. Apply the
[closed subspace test](one-point-countably-compact-cover-test.md).
$\blacksquare$
