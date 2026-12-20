---
value: true
status: lean
lean: TopologyByExample.SequenceCone.kThree
---
Two compact Hausdorff subspaces suffice to detect closed sets.
The cone $K$ is [compact](compact.md) and [Hausdorff](unique-sequential-limits.md).
The subspace $S=\{p\}\cup\{s_n:n\in\mathbb N\}$ is compact by
convergence to $p$. Each $s_n$ is isolated in $S$ by its open arm.
Its complement in $S$ is open too, since the union of $p$ and all
the other principal arms is open in $X$. This separates any two
distinct points of $S$ by disjoint neighbourhoods.

Suppose $A\subseteq X$ has closed trace in both $K$ and $S$.
Then $X\setminus A$ has open trace in $K$. If it contains $p$,
its open trace in $S$ contains a tail of $(s_n)$. Hence $X\setminus A$
is open and $A$ is closed. $\blacksquare$
