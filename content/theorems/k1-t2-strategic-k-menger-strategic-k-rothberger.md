---
name: Single choices in the $k$-cover game on Hausdorff $k_1$-spaces
kind: implication
hypotheses: [t2, k1-space, strategically-k-menger]
conclusion: strategically-k-rothberger
status: lean
lean: TopologyByExample.CoverGames.strategicKRothberger_of_kOne_t2
lean_proof: "@TopologyByExample.CoverGames.strategicKRothberger_of_kOne_t2 X t h1 h2 h3"
---
## Statement

In a [Hausdorff](../properties/t2.md) [$k_1$-space](../properties/k1-space.md),
if the second player can win the [$k$-Menger game](../properties/strategically-k-menger.md),
then the second player can win the [$k$-Rothberger game](../properties/strategically-k-rothberger.md).
Thus a strategy allowing finite selections can be replaced by one
choosing just one set on each turn.

## Proof

For each fixed sequence of $k$-covers, [single selections can be made
which eventually contain each compact set](k1-t2-eventual-k-selections.md).
In particular they form a $k$-cover. This gives the
[$k$-Rothberger property](../properties/k-rothberger.md).
[Adaptive selection](k-rothberger-strategic-k-menger-strategic-k-rothberger.md)
combines it with the given finite-selection strategy to obtain a winning
strategy for single selections. $\blacksquare$
