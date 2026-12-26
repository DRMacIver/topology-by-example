---
name: Strong selection in Fréchet–Urysohn $\alpha_4$ spaces
kind: implication
hypotheses: [frechet-urysohn, alpha-4]
conclusion: strongly-frechet-urysohn
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.of_alphaFour
lean_proof: "@TopologyByExample.StronglyFrechetUrysohn.of_alphaFour X t h1 h2"
---
## Statement

Every [Fréchet–Urysohn](../properties/frechet-urysohn.md) space with
[property $\alpha_4$](../properties/alpha-4.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

These assumptions yield [countable strong fan tightness](frechet-urysohn-alpha-4-implies-countable-strong-fan-tightness.md).
Now use the [diagonal selection argument](frechet-urysohn-strong-fan-implies-strongly-frechet-urysohn.md). $\blacksquare$
