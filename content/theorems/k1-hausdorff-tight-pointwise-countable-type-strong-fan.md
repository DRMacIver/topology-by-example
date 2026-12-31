---
name: 'Strong fan tightness from Hausdorff compact subspaces at points of countable type'
kind: implication
hypotheses: [countable-tightness, k1-space, k1-hausdorff, pointwise-countable-type]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.CompactFan.fan_type
lean_proof: >-
  @TopologyByExample.CompactFan.fan_type X t h1 h2 h3 h4
---
## Statement

Let $X$ be a [$k_1$-Hausdorff](../properties/k1-hausdorff.md)
[$k_1$-space](../properties/k1-space.md) of
[pointwise countable type](../properties/pointwise-countable-type.md).
If $X$ has [countable tightness](../properties/countable-tightness.md),
then $X$ has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Each compact subspace is Hausdorff, so it is regular and locally
compact. It inherits countable tightness, giving
[countable strong fan tightness](regular-countably-compact-countable-tightness-strong-fan.md)
and in particular countable fan tightness. The latter gives
[simultaneous compact witnesses](pointwise-countable-type-compact-witnesses.md).
Thus the [compact witness test](compact-witnesses-fan-tightness.md)
transfers the strong form to $X$. $\blacksquare$
