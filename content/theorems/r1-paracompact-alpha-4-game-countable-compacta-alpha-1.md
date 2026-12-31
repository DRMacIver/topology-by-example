---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game in paracompact $R_1$ spaces with countable compact subsets'
kind: implication
hypotheses: [alpha-4, paracompact, r1, strategically-k-menger, compact-sets-countable]
conclusion: alpha-1
status: lean
lean: TopologyByExample.AlphaNetwork.game_small
lean_proof: "@TopologyByExample.AlphaNetwork.game_small X t h1 h2 (.inl h3) h4 h5"
---
## Statement

In any [paracompact](../properties/paracompact.md)
[$R_1$](../properties/r1.md) space in which
[compact subsets are countable](../properties/compact-sets-countable.md),
[strategic $k$-Menger](../properties/strategically-k-menger.md) and
[$\alpha_4$](../properties/alpha-4.md) together imply
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Each compact subspace inherits $R_1$ and witnesses its own pointwise
countable type. As it is countable, it is
[first countable](pointwise-countable-type-r1-compact-sets-countable-first-countable.md).
Thus it has [$\alpha_1$](first-countable-implies-alpha-1.md). Apply the
[compact tests in the game](paracompact-alpha-4-strategic-k-menger-compact-tests.md).
$\blacksquare$
