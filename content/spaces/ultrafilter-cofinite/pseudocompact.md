---
value: false
status: lean
lean: TopologyByExample.MediumCluster10.ultrafilterCofinite_not_pseudocompactSpace
---
## Proof

Partition $\mathbb{N}$ into infinitely many pairwise disjoint sets $A_0, A_1, \dots$ none of which belongs to the non-principal ultrafilter $\mathcal{U}$, or more simply pick a set $B \notin \mathcal{U}$ that is infinite and enumerate it as $(b_k)_{k \in \mathbb{N}}$. Defining $f$ to take the value $k$ on the isolated point $b_k$ and $0$ everywhere else yields a continuous real-valued function (its preimage of any neighbourhood of $0$ contains all isolated points outside $B$ and all core points, hence is open) that is unbounded above. Thus the space is not pseudocompact. $\blacksquare$
