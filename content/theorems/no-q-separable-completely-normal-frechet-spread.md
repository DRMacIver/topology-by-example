---
name: 'Countable spread in separable completely normal Fréchet–Urysohn spaces without uncountable $Q$-sets'
kind: implication
hypotheses: [t2, separable, frechet-urysohn, completely-normal]
conclusion: countable-spread
axioms: [~uncountable-q-set]
status: lean
lean: TopologyByExample.GammaTowers.spread_of_no_q
---
## Statement

Assume [every $Q$-set in Cantor space is countable](../axioms/uncountable-q-set.md).
Then each [separable](../properties/separable.md)
[completely normal](../properties/completely-normal.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md)
[Hausdorff](../properties/t2.md) space has
[countable spread](../properties/countable-spread.md).

## Proof

Every discrete subspace gives a
[$Q$-set of the same size](discrete-q.md).
The hypothesis makes that subspace countable. $\blacksquare$
