---
name: Two turns of memory for finite or compact targets force countability in weak P-spaces
kind: general
concerns: {properties: [countable-sets-closed, 2-markov-menger, omega-menger, strategically-k-menger]}
status: lean
lean: TopologyByExample.CoverGames.countable_of_two_targets
---
## Statement

Suppose that [countable subsets of $X$ are closed](../properties/countable-sets-closed.md).
Play the Menger game with targets either [all finite subsets](../properties/omega-menger.md)
or [all compact subsets](../properties/strategically-k-menger.md).
Each cover consists of proper open subsets and must contain every target
in some member. The second player selects finitely many members of each
cover, and every target must lie in one of the selected sets. If the second player can
win using only the inning number and the current and preceding covers,
then $X$ is countable.

## Proof

The same strategy requirement holds on the square by
[preservation in finite powers](cover-games-finite-powers.md).
This gives a [2-Markov Menger](../properties/2-markov-menger.md)
strategy on the square. Indeed, replace an arbitrary open cover by
its finite unions. If these include the whole space, just play
a finite subcover. Otherwise, the new family covers every target
by compactness. Implement each selected union by its finitely many
original members. If the preceding cover has a finite subcover, use a fixed legal family
in its place. The finite subcover already played for it has won.
This conversion takes no extra memory.
By the [product obstruction](weak-p-space-product-obstructs-2-markov-menger.md),
the square could not have such a strategy if $X$ were uncountable. $\blacksquare$
