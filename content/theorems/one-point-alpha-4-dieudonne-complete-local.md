---
name: 'Dieudonné complete spaces of pointwise countable type are weakly locally compact if their one-point compactification has $\alpha_4$'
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
Uniform spaces are regular. Hence each point in the closure of a
compact set is indistinguishable from a point of the set, and the
closure is compact.
Each point of $X$ lies in a compact set with a countable outer base,
so the [compact neighbourhood test](one-point-alpha-4-compact-neighbourhood-test.md)
gives the conclusion. $\blacksquare$
