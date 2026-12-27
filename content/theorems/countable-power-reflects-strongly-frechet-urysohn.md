---
name: Strong Fréchet–Urysohn selection from a countable power
kind: transfer
operator: countable-power
clauses:
  - [~result.strongly-frechet-urysohn, arg1.strongly-frechet-urysohn]
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.of_countable_power
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md), then $X$ is strongly Fréchet–Urysohn.

## Proof

The [diagonal embedding](countable-power-diagonal-embedding.md) identifies
$X$ with the subspace of constant sequences. The property
[passes to subspaces](strong-frechet-induced.md). $\blacksquare$
