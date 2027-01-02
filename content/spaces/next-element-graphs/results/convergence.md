---
name: Convergence at the extra point
order: 1
status: lean
lean: TopologyByExample.NextGraphs.converges
---
## Statement

For $A\subseteq X$, every neighbourhood of $p$ contains all but finitely
many points of $A$ if and only if $A\cap J_\xi$ is finite for every
$\xi<\omega_1$.

## Proof

*Finite intersections imply convergence.* Every open neighbourhood
of $p$ contains all but finitely many points of such an $A$ by
definition. Each neighbourhood contains an open one.

*Convergence implies finite intersections.* The set $X\setminus J_\xi$
is open by the same definition and contains $p$. Its complement
therefore meets $A$ in a finite set. $\blacksquare$
