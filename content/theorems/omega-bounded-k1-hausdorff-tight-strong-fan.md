---
name: 'Strong fan tightness in $\omega$-bounded $k_1$-Hausdorff spaces'
kind: implication
hypotheses: [omega-bounded, countable-tightness, k1-hausdorff]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.CompactFan.fan_omega
lean_proof: >-
  @TopologyByExample.CompactFan.fan_omega X t h2 (.inr h3) h1
---
## Statement

Every [$\omega$-bounded](../properties/omega-bounded.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space of
[countable tightness](../properties/countable-tightness.md) has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

There are [simultaneous compact witnesses](omega-bounded-compact-witnesses.md)
for countably many closures. Each compact subspace is Hausdorff,
hence regular, and inherits countable tightness. It therefore has
[countable strong fan tightness](regular-countably-compact-countable-tightness-strong-fan.md).
Apply the [compact witness test](compact-witnesses-fan-tightness.md).
$\blacksquare$
