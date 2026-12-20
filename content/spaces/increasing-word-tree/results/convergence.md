---
name: Convergence at the root
order: 1
status: lean
lean: TopologyByExample.Alpha.Tree.converges_iff
---
## Statement

Every neighbourhood of the root contains all but finitely many points
of $A\subseteq T$ if and only if $A$ meets every branch in a finite set.

## Proof

*If $A$ meets every branch in a finite set.* The condition on $A$ is
part of the [definition of the topology](../index.md).

*If each neighbourhood contains all but finitely many points of $A$.*
For each $x\subseteq\mathbb N$ the set $(T\setminus B_x)\cup\{r\}$
is an open neighbourhood of $r$. Hence $A\cap B_x$ is finite.
$\blacksquare$
