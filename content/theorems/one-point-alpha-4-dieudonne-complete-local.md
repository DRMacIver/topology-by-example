---
name: 'The fourth $\alpha$-property at infinity in a Dieudonné complete space of pointwise countable type'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.dieudonne-complete, ~result.alpha-4, ~arg1.pointwise-countable-type, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.Alpha.local_of_four_dieudonne
lean_proof: "fun d a ↦ @TopologyByExample.Alpha.local_of_four_dieudonne X t d a"
---
## Statement

Let $X$ be [Dieudonné complete](../properties/dieudonne-complete.md)
and of [pointwise countable type](../properties/pointwise-countable-type.md).
If its [one-point compactification](../operators/one-point-compactification.md)
has [$\alpha_4$](../properties/alpha-4.md), then $X$ is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

A compatible complete uniformity gives
[Fréchet selection at infinity](one-point-dieudonne-complete-frechet.md)
regardless of the selection properties at ordinary points.
Since uniform spaces are regular, compact sets have compact closure
as in the [$R_1$ case](one-point-alpha-4-pointwise-countable-type-local.md).
Each point of $X$ lies in a compact set with a countable outer base,
so the [compact neighbourhood test](one-point-alpha-4-compact-neighbourhood-test.md)
gives the conclusion. $\blacksquare$
