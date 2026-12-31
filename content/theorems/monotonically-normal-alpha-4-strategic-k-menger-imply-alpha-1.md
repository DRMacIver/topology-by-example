---
name: 'Monotonically normal strategically $k$-Menger spaces with $\alpha_4$ have $\alpha_1$'
kind: implication
hypotheses: [monotonically-normal, alpha-4, strategically-k-menger]
conclusion: alpha-1
status: lean
lean: TopologyByExample.AlphaMonotone.game
lean_proof: "@TopologyByExample.AlphaMonotone.game X t h1 h2 h3"
---
## Statement

Every [monotonically normal](../properties/monotonically-normal.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md)
space with [$\alpha_4$](../properties/alpha-4.md) has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Apply the [game theorem for continuous injections](monotone-normality-k-menger-game.md)
to the identity map. $\blacksquare$
