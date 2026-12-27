---
name: "Closed pseudocharacter under Urysohn separation"
kind: implication
hypotheses: [almost-hereditarily-lindelof, urysohn]
conclusion: countable-closed-pseudocharacter
status: lean
lean: TopologyByExample.AlmostHereditarilyLindelof.closedPoints
---
## Statement

Every [Urysohn](../properties/urysohn.md) [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md) space has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).

## Proof

For each $y\ne x$ choose open neighbourhoods $U_y$ of $x$ and $V_y$
of $y$ with disjoint closures. Take countably many $V_y$ whose closures
cover $X\setminus\{x\}$. The closures of the corresponding $U_y$ have
only $x$ in common. $\blacksquare$
