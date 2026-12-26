---
name: 'Adherence of a set of natural points'
order: 3
status: lean
lean: TopologyByExample.PsiPartitions.Data.tip_mem_closure_iff
---
## Statement

Let $Z\subseteq\mathbb N$. A tip $p_i$ lies in $\overline Z$ if
and only if $A_i\cap Z$ is infinite.

## Proof

*Sufficiency.* Every neighbourhood of $p_i$ contains all but
finitely many points of $A_i$, so it meets $Z$.

*Necessity.* If $A_i\cap Z$ is finite, deleting that intersection
from $A_i$ gives a basic neighbourhood of $p_i$ disjoint from $Z$. $\blacksquare$
