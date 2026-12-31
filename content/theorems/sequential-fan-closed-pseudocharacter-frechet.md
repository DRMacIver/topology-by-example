---
name: 'Fréchet selection from fan tightness and countable closed pseudocharacter'
kind: implication
hypotheses: [countable-fan-tightness, sequential, countable-closed-pseudocharacter]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_of_closedPseudo
lean_proof: >-
  @TopologyByExample.FanTightness.frechet_of_closedPseudo X t h1 h2 h3
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Assume $X$ has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The space is [Hausdorff](countable-closed-pseudocharacter-implies-t2.md).
Given $x\in\overline A$, take decreasing open neighbourhoods $V_n$
of $x$ whose closures intersect in $\{x\}$, using successive finite
intersections. Each $A\cap V_n$ still has $x$ in its closure. Apply
the [finite selection argument](sequential-fan-selection.md). $\blacksquare$

In particular $X$ has [$\alpha_4$](frechet-urysohn-countable-fan-tightness-implies-alpha-4.md)
and hence is [strongly Fréchet–Urysohn](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md).
