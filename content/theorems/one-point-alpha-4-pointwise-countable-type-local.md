---
name: '$R_1$ or KC spaces of pointwise countable type are weakly locally compact if their one-point compactification is Fréchet–Urysohn with $\alpha_4$'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.r1, ~result.alpha-4, ~result.frechet-urysohn, ~arg1.pointwise-countable-type, arg1.weakly-locally-compact]
  - [~arg1.kc-space, ~result.alpha-4, ~result.frechet-urysohn, ~arg1.pointwise-countable-type, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.Alpha.local_of_four_r1
lean_proof: >-
  ⟨fun r a f ↦ @TopologyByExample.Alpha.local_of_four_r1 X t r a f,
  fun k a f ↦ @TopologyByExample.Alpha.local_of_four_kc X t k a f⟩
---
## Statement

Let $X$ be of [pointwise countable type](../properties/pointwise-countable-type.md)
and either [$R_1$](../properties/r1.md) or [KC](../properties/kc-space.md).
If its [one-point compactification](../operators/one-point-compactification.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md) and has
[$\alpha_4$](../properties/alpha-4.md), then $X$ is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Each compact subset has compact closure. In a KC space this is
immediate. In an $R_1$ space, a point distinguishable from every
point of a compact set $K$ has an open neighbourhood disjoint from
$K$, by separation and a finite subcover. Thus every point in the
closure of $K$ is indistinguishable from some point of $K$, so
every open cover of the closure has a finite subcover.

Now each point of $X$ lies in a compact set with a countable outer
base. Apply the [compact neighbourhood test](one-point-alpha-4-compact-neighbourhood-test.md)
to this set. $\blacksquare$
