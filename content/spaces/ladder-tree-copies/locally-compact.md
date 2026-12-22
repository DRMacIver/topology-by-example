---
value: false
status: lean
lean: TopologyByExample.LadderTreeCopies.not_locallyCompactSpace
---
We show that $p$ has no compact neighbourhood. Suppose that $C$ is one. By the
[description of compact sets](../../theorems/copies-with-limit-compact-sets.md) there are an $m$ and a finite
$F\subseteq Z$ such that $(x,n)\in C$ with $n\ge m$ implies $x\in F$. The hypothesis of that theorem holds by the
[intersection property of neighbourhoods](results/p-points.md) of the points of $Z$, since singletons are closed in $K$.

Since $C$ is a neighbourhood of $p$, there are a neighbourhood $N$ of $\varnothing$ in $K$ and an $n\ge m$ with
$N\times\{n\}\subseteq C$. So $N\subseteq F$ is finite. But $N$ contains some $V(\varnothing,\beta)$, which is infinite.
$\blacksquare$
