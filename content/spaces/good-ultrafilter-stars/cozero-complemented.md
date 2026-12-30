---
value: false
status: lean
lean: TopologyByExample.StarUltrafilters.not_complemented
---
## Proof

The map $q\mapsto\lim_q g$ into $K\times 2^J$ has
[full projections up to $\lambda$](../../theorems/boolean-full-projection-extension.md),
and $|K|=\aleph_1\le\lambda$. By
[cozero complementation for full projections](../../theorems/boolean-full-projection-cozero.md)
it suffices to show that $K$ is not cozero complemented. A countably
infinite set $U$ of isolated points of $K$ is cozero, as a countable
union of clopen singletons, and its closure contains the point at
infinity. A disjoint cozero set $V$ is open, so it misses that point.
Thus $K\setminus V$ is a $G_\delta$ containing infinity. Open
neighbourhoods of infinity have finite complement, so $V$ is countable.
The union $U\cup V$ misses some
isolated point and cannot be dense. $\blacksquare$
