---
value: false
status: lean
lean: TopologyByExample.KTopology.not_regularSpace
---
## Proof

The set $K$ is closed, since its complement $\mathbb{R} \setminus K$ is of the
form $U \setminus B$ with $U = \mathbb{R}$ and $B = K$, and $0 \notin K$. But
[every neighbourhood of $K$ meets every neighbourhood of $0$](results/zero-and-k-not-separated.md),
so $0$ and $K$ have no disjoint open neighbourhoods. $\blacksquare$

Since [metrizable spaces are regular](../../theorems/metrizable-implies-regular.md),
the K-topology is not metrizable.
