---
name: Strongly Fréchet–Urysohn spaces have $\alpha_4$
kind: implication
hypotheses: [strongly-frechet-urysohn]
conclusion: alpha-4
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.alphaFour
---
## Statement

Every [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md) space
has [property $\alpha_4$](../properties/alpha-4.md).

## Proof

The space is [Fréchet–Urysohn](strongly-frechet-urysohn-implies-frechet-urysohn.md)
and has [countable fan tightness](strongly-frechet-urysohn-implies-countable-fan-tightness.md).
[Together](frechet-urysohn-countable-fan-tightness-implies-alpha-4.md)
these imply $\alpha_4$. $\blacksquare$
