---
name: Gluing finite copies of a CW-complex along open cells
kind: general
concerns:
  properties: [cw-complex, compact, t2]
status: lean
lean: TopologyByExample.CellGluing.assemble
---
## Statement

Let $B$ be a compact [CW-complex](../properties/cw-complex.md) and
let $Y$ be Hausdorff. Suppose that the images of finitely many
continuous maps $f_i\colon B\to Y$ cover $Y$ and that

* $f_i(x)=f_j(y)$ implies $x=y$,
* if $f_i$ and $f_j$ agree at a point of an open cell of $B$, they
  agree throughout that open cell.

Then $Y$ admits a CW structure.

## Proof

For each cell $b$ of $B$ choose its characteristic map $\phi_b$ and
write $p_b=\phi_b(0)$. Take one copy of $b$ for each distinct value
$f_i(p_b)$, with characteristic map $f_i\phi_b$ for a representative
index $i$.

The open disks map injectively by the first hypothesis. Their images
cover $Y$ by the second hypothesis. An overlap forces the original
points to be the same, hence to lie in the same open cell of $B$.
The two maps must then agree at its centre, so the copies coincide.
The first hypothesis also ensures that each boundary maps to cells
of strictly lower dimension.

The closed disks map by closed maps, since $Y$ is Hausdorff, and
each has singleton fibres over its open cell. Thus the interior maps
homeomorphically to that cell. Compactness of $B$ gives a finite
cell set, so there are only finitely many closed disk images in $Y$.
This gives closure-finiteness and the weak topology. $\blacksquare$
