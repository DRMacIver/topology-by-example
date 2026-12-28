---
property: sigma-connected
value: true
when: [higher]
status: lean
lean: TopologyByExample.BernsteinGroup.sigma
lean_proof: 'TopologyByExample.BernsteinGroup.sigma A.property h_higher'
---
Let $(F_n)$ be a countable partition of $X$ into relatively closed
sets, padding with empty sets if necessary. Choose closed $C_n\subseteq V$
with $C_n\cap X=F_n$. We extend the partition across all but countably
many points of $V$.

*Counting the exceptions.* For $i\ne j$ the closed set $C_i\cap C_j$
misses $X$, so it is countable. The set $V\setminus\bigcup_n C_n$
also misses $X$ and is a $G_\delta$ subset of the Polish space $V$,
hence Polish. Apply the [Polish subspace criterion](../results/small-model.md)
to the Bernstein set $V\setminus X$ to see that the omitted set is countable.

*Extending the partition.* Delete all these exceptional sets from $V$.
The remainder contains $X$ and is path connected. Indeed any two points
can be joined by two segments through a point outside the countably many
lines through either endpoint and an exceptional point. Such lines are
closed nowhere dense in dimension greater than one and cannot cover
the [Baire space](../../../theorems/completely-metrizable-implies-baire.md)
$V$. The $C_n$ induce a closed partition on this
[σ-connected remainder](../../../theorems/path-connected-implies-sigma-connected.md).
Only one part can be nonempty, and the same follows on $X$. $\blacksquare$
