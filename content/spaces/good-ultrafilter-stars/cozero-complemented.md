---
value: false
status: lean
lean: TopologyByExample.StarUltrafilters.not_complemented
---
## Proof

By [cozero complementation for full projections](../../theorems/boolean-full-projection-cozero.md)
it suffices to show that $K$ is not cozero complemented. A countably
infinite set $U$ of isolated points of $K$ is cozero, and its closure
contains the point at infinity. A disjoint cozero set $V$ has to
miss that point. Thus $K\setminus V$ is a $G_\delta$ containing
infinity, and $V$ is countable. The union $U\cup V$ misses some
isolated point and cannot be dense. $\blacksquare$
