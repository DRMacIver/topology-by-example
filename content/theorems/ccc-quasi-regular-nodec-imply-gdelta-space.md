---
name: 'Quasi-regular ccc nodec spaces have Gδ closed sets'
kind: implication
hypotheses: [nodec, quasi-regular, countable-chain-condition]
conclusion: gdelta-space
status: lean
lean: TopologyByExample.RigidTraces.gdelta
---
## Statement

Every [quasi-regular](../properties/quasi-regular.md)
[nodec](../properties/nodec.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
is a [$G_\delta$ space](../properties/gdelta-space.md).

## Proof

Given an open $U$, take a maximal pairwise disjoint family of
nonempty open sets $V$ with $\overline V\subseteq U$. Such a
family exists by Zorn's lemma. It is countable. Its union $W$
is dense in $U$, since quasi-regularity would otherwise give one
more choice inside $U\setminus\overline W$.

The remainder $U\setminus\bigcup_V\overline V$ lies in the boundary
of the open set $W$, so it is nowhere dense. It is therefore closed.
This writes $U$ as a countable union of closed sets. $\blacksquare$
