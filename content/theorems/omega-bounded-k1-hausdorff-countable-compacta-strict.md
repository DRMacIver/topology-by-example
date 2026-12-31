---
name: 'Strict Fréchet selection in $\omega$-bounded $k_1$-Hausdorff spaces with only countable compact sets and countable tightness'
kind: implication
hypotheses: [k1-hausdorff, omega-bounded, compact-sets-countable, countable-tightness]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.omega_countable
lean_proof: >-
  (@TopologyByExample.Alpha.omega_countable X t (.inr h1) h2 h3).2 h4
---
## Statement

Every [$\omega$-bounded](../properties/omega-bounded.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space
with [only countable compact subsets](../properties/compact-sets-countable.md)
and [countable tightness](../properties/countable-tightness.md)
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Each compact subspace $K$ is Hausdorff. It has
pointwise countable type, since $K$ itself is a compact
neighbourhood of each point. Every compact subset of $K$ is
countable, so $K$ is
[first countable](pointwise-countable-type-r1-compact-sets-countable-first-countable.md).
The [selection theorem for $\omega$-bounded spaces](alpha-omega-bounded-compact-selection.md)
now applies. $\blacksquare$
