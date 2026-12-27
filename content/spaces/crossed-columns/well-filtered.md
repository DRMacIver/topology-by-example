---
value: true
status: lean
lean: TopologyByExample.CrossedColumns.wellFilteredSpace
---
Let $\mathcal K$ be a nonempty filtered family of compact saturated
sets and $U$ an open set containing no member of $\mathcal K$ as a
subset. Each $K\setminus U$ is nonempty and compact. We find a point
outside $U$ common to all the $K$.

Use the [finite sets of labels](compact.md) $C$ and $E$. If
$C(K\setminus U)$ is empty for some $K$, then $K\setminus U$ consists
of the finitely many tops indexed by $E(K\setminus U)$. Some such top
belongs to every member of $\mathcal K$. Otherwise for each top choose
a member omitting it, and take a common refinement of these finitely
many members and $K$. This refinement would lie in $U$.

Otherwise the finite nonempty sets $C(K\setminus U)$ form a filtered
family. The same finite refinement argument gives a label $p$ common
to them all. The points in its column outside $U$ form a nonempty chain.
Their [supremum](scott.md) still lies outside $U$ since the complement
of $U$ is Scott-closed. Each $K$ contains a point of the chain and is
upper in the [specialisation order](t0.md), so it contains the supremum.
$\blacksquare$
