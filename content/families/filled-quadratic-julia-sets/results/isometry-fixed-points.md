---
name: 'Isometries detect the Mandelbrot set'
status: lean
lean: TopologyByExample.PlanarLipschitz.filled_isometry_iff
order: 34
---
## Statement

Every isometric embedding $K_c\to K_c$ has a fixed point if and
only if $c\in M$. In this case all such embeddings fix $0$.

## Proof

Since $f_c(-z)=f_c(z)$, the points $z$ and $-z$ either both
escape or both belong to $K_c$. Thus $K_c=-K_c$, and $K_c$ is
[compact](../values/compact.md). By the
[symmetry criterion](../../../theorems/isometry-fixed-symmetric-set.md)
the assertion is equivalent to $0\in K_c$, which means precisely
$c\in M$. When this holds, the
[centre is fixed](../../../theorems/isometry-centre-symmetric-set.md)
by every isometric embedding. $\blacksquare$
