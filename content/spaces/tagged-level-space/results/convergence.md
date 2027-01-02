---
name: 'Convergence at the origin'
order: 1
status: lean
lean: TopologyByExample.TaggedLevels.Space.converges
---
## Statement

For $A\subseteq\mathbb N$, every neighbourhood of $0$ contains all
but finitely many points of $A$ if and only if $A\cap C_f$ is finite
for every $f\in S$.

## Proof

*Finite intersections suffice.* Such a set $A$ is one of the sets
in the rule defining open neighbourhoods of $0$.

*Convergence forces finite intersections.* For each $f\in S$, the set
$\mathbb N\setminus C_f$ contains $0$ and is open by the same rule.
It contains all but finitely many points of $A$. $\blacksquare$
