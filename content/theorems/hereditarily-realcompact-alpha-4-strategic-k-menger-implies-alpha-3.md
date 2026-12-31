---
name: 'Strategically $k$-Menger hereditarily realcompact spaces with $\alpha_4$ have $\alpha_3$'
kind: implication
hypotheses: [hereditarily-realcompact, alpha-4, strategically-k-menger]
conclusion: alpha-3
status: lean
lean: TopologyByExample.Alpha.three_of_hereditary_realcompact_game
lean_proof: "@TopologyByExample.Alpha.three_of_hereditary_realcompact_game X t h1 h2 h3"
---
## Statement

Every [hereditarily realcompact](../properties/hereditarily-realcompact.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md)
space with [$\alpha_4$](../properties/alpha-4.md) has
[$\alpha_3$](../properties/alpha-3.md).

## Proof

By the [game argument](alpha-4-strategic-k-menger-absorption.md),
at each point $x$ there is a set $V$ covered by a finite subfamily
of each open cover of the space, such that $V$ misses only finitely
many points of every set converging to $x$. These are the hypotheses
of the [relative compactness criterion](realcompact-absorption-alpha-3.md).
$\blacksquare$
