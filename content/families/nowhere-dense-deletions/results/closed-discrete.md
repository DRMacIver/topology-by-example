---
name: 'Allowed deletions are closed discrete'
order: 13
status: lean
lean: TopologyByExample.ThinDeletion.closed_discrete
---
## Statement

Every allowed deletion is closed and discrete in $X_\kappa$.

## Proof

All subsets of an allowed deletion $N$ are themselves allowed
deletions, hence have open complement. In particular $N$ is
closed, and the complement of $N\setminus\{x\}$ isolates
each $x$ in $N$. $\blacksquare$
