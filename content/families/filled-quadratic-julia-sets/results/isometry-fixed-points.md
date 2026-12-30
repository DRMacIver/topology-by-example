---
name: 'Isometries detect the Mandelbrot set'
status: lean
lean: TopologyByExample.PlanarLipschitz.filled_isometry_iff
order: 34
---
## Statement

Every isometric embedding $K_c\to K_c$ has a fixed point if and
only if $c\in M$.

## Proof

Since $f_c(-z)=f_c(z)$, the points $z$ and $-z$ either both
escape or both belong to $K_c$. Thus the *half-turn* $z\mapsto-z$
maps $K_c$ onto itself, that is $K_c=-K_c$, and $K_c$ is
[compact](../values/compact.md). By the
[symmetry criterion](../../../theorems/isometry-fixed-symmetric-set.md)
the assertion is equivalent to $0\in K_c$, which means precisely
$c\in M$. $\blacksquare$

When $c\in M$, every isometric embedding $K_c\to K_c$
[fixes the centre](../../../theorems/isometry-centre-symmetric-set.md) $0$.
