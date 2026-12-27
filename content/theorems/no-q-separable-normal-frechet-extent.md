---
name: 'Countable extent in separable normal Fréchet–Urysohn spaces without uncountable $Q$-sets'
kind: implication
hypotheses: [t2, separable, frechet-urysohn, normal]
conclusion: countable-extent
axioms: [~uncountable-q-set]
status: lean
lean: TopologyByExample.GammaTowers.extent_of_no_q
---
## Statement

Assume [every $Q$-set in Cantor space is countable](../axioms/uncountable-q-set.md).
Then each [separable](../properties/separable.md)
[normal](../properties/normal.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md)
[Hausdorff](../properties/t2.md) space has
[countable extent](../properties/countable-extent.md).

## Proof

A closed discrete subspace gives a
[$Q$-set of the same size](closed-discrete-q.md).
Hence each such subspace is countable. $\blacksquare$
