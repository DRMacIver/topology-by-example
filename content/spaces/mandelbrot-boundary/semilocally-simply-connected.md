---
value: false
status: lean
lean: TopologyByExample.MandelbrotBoundary.not_semiSimple
---
## Proof

The [compact](compact.md) metrizable boundary is
[locally connected](locally-connected.md), hence
[locally path connected](../../theorems/completely-metrizable-locally-connected-implies-locally-path-connected.md).
It is [connected](connected.md), hence
[path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md).
If it were semilocally simply connected its
[fundamental group would be finitely generated](../../theorems/compact-hausdorff-locally-path-connected-semilocally-simple-fg-fundamental.md).

Choose $n$ distinct [interior components](../mandelbrot-interior/results/planes.md)
and a point $a_i$ in each. Their [Jordan boundaries](../mandelbrot-interior/results/jordan.md)
lie in $B$. Winding numbers about the $a_i$ define a homomorphism from the fundamental
group of $B$ onto $\mathbb Z^n$. Indeed, a loop going once around the $i$th boundary
in positive orientation winds once about $a_i$ and zero times about every other $a_j$.
Joining each loop to the basepoint by a path and returning along the reverse path
preserves these numbers. Surjectivity for arbitrarily large $n$ contradicts finite
generation. $\blacksquare$
