---
name: A criterion for hereditary Lindelöfness
order: 5
when: [countable-retained]
status: lean
lean: TopologyByExample.MichaelModification.hereditarilyLindelof_iff
---
## Statement

Suppose $D$ is countable. Then $M(D,L)$ is
[hereditarily Lindelöf](../../../properties/hereditarily-lindelof.md)
if and only if $L$ is countable.

## Proof

*Countability suffices.* When $L$ is countable, so is $D\cup L$.
Every subspace admits countable subcovers by choosing a cover
member at each point.

*Hereditary Lindelöfness gives countability.* The subspace
$L\setminus D$ is discrete. If it is Lindelöf then its cover by
singletons has a countable subcover. The remaining points of $L$
lie in the countable set $D$. $\blacksquare$
