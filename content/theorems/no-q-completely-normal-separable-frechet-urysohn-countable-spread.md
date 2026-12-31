---
name: 'Countable spread from Fréchet selection and complete normality without uncountable $Q$-sets'
kind: implication
hypotheses: [completely-normal, separable, frechet-urysohn]
conclusion: countable-spread
axioms: ['~uncountable-q-set']
status: lean
lean: TopologyByExample.GammaTowers.spread_of_limits
lean_proof: >-
  @TopologyByExample.GammaTowers.spread_of_limits X t h1 h2 h3 a1
---
## Statement

Assume [every $Q$-set in Cantor space is countable](../axioms/uncountable-q-set.md).
Every [completely normal](../properties/completely-normal.md)
[separable](../properties/separable.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space then has
[countable spread](../properties/countable-spread.md).

## Proof

Choose a countable dense subset $C$. Every point is a limit of a
sequence from $C$, so each discrete set
[injects into Cantor space with a $Q$-set as image](completely-normal-sequential-limits-q-set.md).
By assumption that image is countable. $\blacksquare$
