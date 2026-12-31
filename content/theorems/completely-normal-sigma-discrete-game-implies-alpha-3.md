---
name: 'From $\alpha_4$ to $\alpha_3$ by the $k$-Menger game on completely normal $\sigma$-discrete spaces'
kind: implication
hypotheses: [completely-normal, t1, sigma-discrete, alpha-4, strategically-k-menger]
conclusion: alpha-3
status: lean
lean: TopologyByExample.Alpha.three_of_game_discrete
lean_proof: "@TopologyByExample.Alpha.three_of_game_discrete X t h1 h2 h3 h4 h5"
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space that is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md) also has
[$\alpha_3$](../properties/alpha-3.md).

## Proof

At each point the [winning strategy and $\alpha_4$](alpha-4-strategic-k-menger-absorption.md)
give a relatively compact set containing all but finitely many points
of each set converging to that point. The
[relative compactness criterion](sigma-discrete-relative-alpha-3.md)
now gives $\alpha_3$. $\blacksquare$
