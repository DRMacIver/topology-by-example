---
value: true
status: lean
lean: TopologyByExample.ThomasPlank.scatteredSpace
---
The Fort spaces $S$ and $[0, \omega]$ on the infinite sets $\mathbb{R}$ and $\mathbb{N}$ are
[almost discrete](../../families/fort-spaces/values/almost-discrete.md): each has exactly one point
that is not isolated. So every nonempty subset of either has a point isolated in it (any point other
than the added one, or the added one if the subset is a singleton), and both are scattered. Both
are nonempty, so $T$ is scattered, by the theorem that
[a product of two nonempty spaces is scattered iff both factors are](../../theorems/product-scattered.md).
The inclusion of $D$ in $T$ is continuous and injective, so $D$ is scattered, by the theorem that
[a space mapping injectively and continuously into a scattered space is scattered](../../theorems/injective-continuous-scattered.md).
$\blacksquare$
