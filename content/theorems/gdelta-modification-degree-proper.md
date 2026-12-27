---
name: Proper surjections preserving $L_\delta$
kind: general
concerns: {operators: [gdelta-modification], properties: [lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.Cardinals.gdeltaLindelofDegree_of_proper
---
## Statement

If $f:X\to Y$ is a proper surjection and each fibre has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md),
then $L_\delta(X)=L_\delta(Y)$.

## Proof

A proper map is closed with compact fibres, so the
[closed map bound](gdelta-modification-degree-closed-map.md)
gives $L_\delta(X)\leq L_\delta(Y)$. In the other direction,
pull back a cover of $Y$ by $G_\delta$ sets to $X$. A subcover
of cardinality at most $L_\delta(X)$ gives a subcover of $Y$ of
the same or smaller cardinality by surjectivity. Use the
[cover criterion](gdelta-modification-degree.md). $\blacksquare$
