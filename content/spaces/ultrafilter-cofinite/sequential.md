---
value: false
status: lean
lean: TopologyByExample.MediumCluster10.ultrafilterCofinite_not_sequentialSpace
---
## Proof

The set $I$ of isolated points is not closed, since every open neighbourhood of a core point meets $I$ in a member of the non-principal ultrafilter $\mathcal{U}$. However, $I$ is sequentially closed: if a sequence in $I$ converged to a core point $c_m$, its range would be infinite and could be partitioned into two disjoint infinite subsets, at least one of which is not in $\mathcal{U}$, yielding an open neighbourhood of $c_m$ missing infinitely many terms of the sequence. Hence the space is not sequential. $\blacksquare$
