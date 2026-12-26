---
name: Strict Fréchet–Urysohn selection from a countable power
kind: transfer
operator: countable-power
clauses:
  - [~result.strictly-frechet-urysohn, arg1.strictly-frechet-urysohn]
status: lean
lean: TopologyByExample.StrictlyFrechetUrysohn.of_countable_power
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md), then $X$ is strictly Fréchet–Urysohn.

## Proof

The [diagonal embedding](countable-power-diagonal-embedding.md) identifies
$X$ with the subspace of constant sequences. The property
[passes to subspaces](strict-frechet-induced.md). $\blacksquare$
