---
name: Convergence at zero
order: 1
status: lean
lean: TopologyByExample.Alpha.Slice.converges_iff
---
## Statement

Every neighbourhood of $0$ contains all but finitely many points of
$S\subseteq\mathbb N$ if and only if $S$ has finite intersection with
every member of $\mathcal A$.

## Proof

*If $S$ has finite intersection with every member of $\mathcal A$.*
Each open neighbourhood of $0$ contains all but finitely many points
of $S$ by the [definition of the topology](../index.md).

*If every neighbourhood of $0$ contains all but finitely many points
of $S$.* For $A\in\mathcal A$, the set
$(\mathbb N\setminus A)\cup\{0\}$ is an open neighbourhood of $0$.
Thus $S\cap A$ is finite. $\blacksquare$
