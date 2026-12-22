---
value: false
status: lean
lean: TopologyByExample.Alpha.cantorCube
---
Index the coordinates by $\mathbb{N}^{\mathbb{N}}$, which has the cardinality
of the continuum. Let $p_{i,k}(d)=1$ when $d(i)=k$ and $0$ otherwise.
These points are pairwise distinct because values at distinct arguments
can be prescribed independently. For fixed $i$ they converge to zero as
$k$ tends to infinity, since at each coordinate at most one term is nonzero.

Given a diagonal $p_{i,d(i)}$, the neighbourhood of zero requiring value
zero at coordinate $d$ misses the whole diagonal. The
[fan obstruction](../../theorems/fan-obstructs-alpha-4.md) applies. $\blacksquare$
