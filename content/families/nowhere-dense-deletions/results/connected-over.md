---
name: 'Connected sets with the closure of an open set'
order: 36
status: lean
lean: TopologyByExample.ThinDeletion.connected_over
---
## Statement

Suppose $S\subseteq X$ is [connected](../../../properties/connected.md)
and has the same closure as an open set $U$ in $X$. Then $S$
remains connected in $X_\kappa$.

## Proof

Whenever an original open set $V$ meets $S$, it meets $U$ as
well. For each allowed deletion $N$, the nonempty open set
$V\cap U$ contains a nonempty open set missing $N$. This set
meets $S$ since $U$ is contained in its closure. Thus
$V\setminus N$ still meets $S$.

In any separation of $S$ in $X_\kappa$, cover each side by
basic neighbourhoods missing the other side. Replacing each
basic neighbourhood by its original open part still misses
the opposite side on $S$. Indeed, if such an open part met
the opposite side, its intersection with the open part of a
basic neighbourhood from that side would meet $S$. The first
paragraph, applied with the union of the two deletions, would
give a point of $S$ in both neighbourhoods. Thus replacing
the neighbourhoods gives a separation in $X$, a contradiction. $\blacksquare$
