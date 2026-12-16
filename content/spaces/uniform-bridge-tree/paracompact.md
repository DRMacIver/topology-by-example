---
value: true
status: lean
lean: instance
---
## Proof

Given an open cover, use the [network of closed sets](sigma-locally-finite-network.md).
In each of its discrete families keep just those sets lying in some member
of the cover and choose such a member for each retained set.
By [collectionwise normality](collectionwise-normal.md) there is a
[discrete open expansion](../../theorems/collectionwise-normal-discrete-open-expansions.md)
within the chosen cover members. Denote the expanded families by
$\mathcal V_n$ and the union of the retained closed sets in family $n$ by
$F_n$. Each $F_n$ is closed by discreteness, and these sets cover the tree
by the network property.

By normality choose closed neighbourhoods $B_n$ of $F_n$ contained in
$\bigcup\mathcal V_n$. Take all open sets
$$V\setminus\bigcup_{k<n}B_k \qquad (V\in\mathcal V_n).$$
These refine the given cover and still cover, since each point belongs to
a first $B_n$. The interior of that $B_n$ misses all later families, and
each of the first $n+1$ families is discrete. Intersecting finitely many
neighbourhoods therefore gives local finiteness. $\blacksquare$
