---
name: 'The projection to the square is the Hausdorff reflection'
status: lean
lean: TopologyByExample.BoundaryGerms.reflection
---
## Statement

Let $X$ be [the space](../index.md) and $\pi:X\to M$ its projection to the
square. For every continuous map $f$ from $X$ to a
[Hausdorff](../../../properties/t2.md) space $Z$ there is exactly one
continuous map $g:M\to Z$ with $f=g\circ\pi$.

## Proof

The complement of $C$ is dense in $M$, so the
[Hausdorff reflection theorem for duplication](../../../theorems/compact-open-patch-duplication-reflection.md)
applies. In particular the factor is obtained by restricting to
the [ordinary square](dense-square.md). $\blacksquare$
