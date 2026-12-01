---
value: true
status: lean
lean: instance
---
Making a dense set open [preserves the clopen sets](../../theorems/dense-open-refinement-clopen.md).
The original space is connected, so its only clopen sets are $\varnothing$ and
$X$. The same is true in the refined topology, which is therefore connected.

The identity maps the refined subspace $X\setminus\{p\}$ continuously and
injectively to the [original punctured space](../complete-erdos-dispersion-space/has-dispersion-point.md).
That space is totally disconnected. Thus every connected subset of the refined
punctured space has a singleton image or is empty, and injectivity gives the
same conclusion before taking the image. Hence $p$ is a dispersion point.
$\blacksquare$
