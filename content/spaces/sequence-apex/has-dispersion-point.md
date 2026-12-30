---
value: true
status: lean
lean: TopologyByExample.SequenceApex.dispersion
---
Deleting $p$ leaves a [totally separated space](results/puncture.md).
It remains to prove connectedness.

Suppose $X$ is separated into nonempty open sets $A,B$ with
$p\in A$. Let $U,V$ be the unions of all ambient open sets with
trace in $A,B$ respectively. Since $X$ is
[dense](results/large-projections.md) in $Z$, the open sets $U,V$
are disjoint. Each point in $A$ has both assigned tails in $U$,
and similarly for $B$ and $V$. Taking limits shows that
$\overline U\cup\overline V$ contains $X$, hence all of $Z$.

The label projection of $U$ contains $D$, since the sequence at
$p$ visits every label $q_n$ in each tail. The projection of $V$
is nonempty open, since $B$ is nonempty and $V$ contains assigned
tails. Thus some vertical line meets both $U$ and $V$. The
[common boundary construction](results/boundary.md) gives a graph
point with one sequence entirely in $U$ and the other entirely in
$V$. Whichever side contains this point must contain both tails
in its ambient open part, contradicting disjointness. $\blacksquare$
