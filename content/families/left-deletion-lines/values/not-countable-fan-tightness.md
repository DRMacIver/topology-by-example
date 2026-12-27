---
property: countable-fan-tightness
value: false
status: lean
lean: TopologyByExample.LeftDeletion.Line.not_fan
lean_proof: 'TopologyByExample.LeftDeletion.Line.not_fan I'
---
Each interval $(-1/(n+1),0)$ meets every [neighbourhood of $0$](../results/neighbourhoods.md).
Take finitely many points from each interval. Their union is countable
and becomes ordinarily compact on adjoining $0$, since it has only
finitely many points outside each ordinary neighbourhood of $0$.
It can therefore be deleted at $0$, so $0$ does not belong to its
closure in the refinement. $\blacksquare$
