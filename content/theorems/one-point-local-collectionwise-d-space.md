---
name: 'Selection at infinity over weakly locally compact collectionwise Hausdorff D-spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.collectionwise-hausdorff, ~arg1.weakly-locally-compact, ~arg1.van-douwen-d-space, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.collectionwise-hausdorff, ~arg1.weakly-locally-compact, ~arg1.van-douwen-d-space, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.collectionwise-hausdorff, ~arg1.weakly-locally-compact, ~arg1.van-douwen-d-space, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.collectionwise-hausdorff, ~arg1.weakly-locally-compact, ~arg1.van-douwen-d-space, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.collectionwise-hausdorff, ~arg1.weakly-locally-compact, ~arg1.van-douwen-d-space, ~arg1.alpha-4, result.alpha-4]
  - [~arg1.collectionwise-hausdorff, ~arg1.weakly-locally-compact, ~arg1.van-douwen-d-space, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.collectionwise-hausdorff, ~arg1.weakly-locally-compact, ~arg1.van-douwen-d-space, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.collectionwise-hausdorff, ~arg1.weakly-locally-compact, ~arg1.van-douwen-d-space, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.OnePointTests.trace_dSpace
lean_proof: >-
  ⟨fun c w d ↦ @TopologyByExample.OnePointTests.alpha_local_dSpace X t c w d .one,
  fun c w d ↦ @TopologyByExample.OnePointTests.alpha_local_dSpace X t c w d .half,
  fun c w d ↦ @TopologyByExample.OnePointTests.alpha_local_dSpace X t c w d .two,
  fun c w d ↦ @TopologyByExample.OnePointTests.alpha_local_dSpace X t c w d .three,
  fun c w d ↦ @TopologyByExample.OnePointTests.alpha_local_dSpace X t c w d .four,
  fun c w d f ↦ @TopologyByExample.OnePointTests.frechet_local_dSpace X t c w d f,
  fun c w d ↦ @TopologyByExample.OnePointTests.fan_local_dSpace X t c w d .fin,
  fun c w d ↦ @TopologyByExample.OnePointTests.fan_local_dSpace X t c w d .one⟩
---
## Statement

Let $X$ be a [weakly locally compact](../properties/weakly-locally-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md), [$\alpha_4$](../properties/alpha-4.md),
the [Fréchet–Urysohn property](../properties/frechet-urysohn.md),
[countable fan tightness](../properties/countable-fan-tightness.md) and
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
passes from $X$ to its [one-point compactification](../operators/one-point-compactification.md)
$X^*$.

## Proof

The space $X$ is [locally relatively compact](van-douwen-d-space-cwh-weak-implies-locally-relatively-compact.md)
and the [closure of every countable set is Lindelöf](collectionwise-hausdorff-d-space-separable-closures.md).
Thus every countable trace of the neighbourhood filter at infinity
[has a countable base](one-point-lindelof-closures-traces.md).
The [selection argument for countable traces](one-point-countable-traces-selection.md)
gives all five $\alpha$-properties at infinity.

Each of the remaining hypotheses gives countable tightness on $X$.
For a Fréchet–Urysohn space take the range of a convergent sequence.
For either fan property repeat one set and take the countable union
of the finite selections. Countable tightness
[passes to $X^*$](one-point-van-douwen-d-space-countable-properties.md).
The same selection argument now gives a choice of one point from each
set accumulating at infinity, with the chosen points converging there.
This gives both fan properties at infinity and gives the Fréchet–Urysohn
property there by repeating one set. At ordinary points restrict to
the open subspace $X$. $\blacksquare$
