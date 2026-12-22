---
name: Small sets are closed and discrete
status: lean
lean: TopologyByExample.ColumnRefinementExamples.isClosed_and_isDiscrete_of_small
order: 1
---
## Statement

Every small set $E \subseteq C$ is closed in the refined topology, and its subspace topology is discrete.

## Proof

Let $x \notin E$. Taking $U = C$ and the small set $E$ in the definition of the refined topology shows that $C \setminus E$ satisfies the condition at $x$. So $C \setminus E$ is open. Every subset of $E$ is small, hence closed too, so $E$ is discrete. $\blacksquare$
