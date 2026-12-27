---
name: "Cellularity under the local countable chain condition"
kind: general
concerns: {properties: [locally-ccc, countable-chain-condition, weakly-lindelof]}
status: lean
lean: TopologyByExample.Cardinals.cellularity_le_weakLindelofDegree
---
## Statement

If $X$ satisfies [the local countable chain condition](../properties/locally-ccc.md), then its cellularity is at most its weak Lindelöf degree.
With both cardinals taken to be at least $\aleph_0$, the inequality is $c(X)\leq wL(X)$.

## Proof

Choose at most $wL(X)$ neighbourhoods satisfying the countable chain
condition whose interiors have dense union. Given a pairwise disjoint
family of nonempty open sets, each member meets some chosen neighbourhood.
In any one neighbourhood, the nonempty traces form a disjoint family
of nonempty open sets, so only countably many members meet it.
The whole family therefore has cardinality at most $wL(X)$. $\blacksquare$
