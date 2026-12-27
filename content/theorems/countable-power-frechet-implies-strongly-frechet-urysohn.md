---
name: Fréchet–Urysohn countable powers are strongly Fréchet–Urysohn
kind: transfer
operator: countable-power
clauses:
  - [~result.frechet-urysohn, result.strongly-frechet-urysohn]
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.countable_power
---
## Statement

A [countable power](../operators/countable-power.md) $X^{\mathbb N}$ that is
[Fréchet–Urysohn](../properties/frechet-urysohn.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

Interleaving two sequences gives a homeomorphism from the square of the
countable power to the power itself. Thus its square is Fréchet–Urysohn.
Apply the [square criterion](frechet-urysohn-square-implies-strongly-frechet-urysohn.md). $\blacksquare$
