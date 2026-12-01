---
value: true
status: lean
lean: TopologyByExample.DeletedDiameter.countablyMetacompactSpace
---
Let $\{U_i\}$ be a countable open cover, let $E_i$ be the Euclidean interior
of $U_i$, and put $R=X\setminus\bigcup_i E_i$. The set $R$ is Euclidean
closed, hence closed in the deleted diameter topology.

It is also discrete in that topology. For $z\in R$, choose a basic
neighbourhood contained in a cover member $U_i$. Removing $z$ from this
neighbourhood gives a Euclidean open set, contained in $E_i$ and therefore
disjoint from $R$. Thus this neighbourhood meets $R$ only at $z$.

Write each Euclidean open set $E_i$ as a countable union of Euclidean closed
sets. These remain closed in the finer topology, are subordinate to the
cover, and have closed discrete remainder $R$. The
[closed discrete remainder criterion](../../theorems/countable-closed-refinement-discrete-remainder.md)
gives a point-finite open refinement. $\blacksquare$
