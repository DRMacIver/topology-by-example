---
name: Continuous images and projective covering properties
kind: general
concerns: {properties: [projectively-sigma-compact, projectively-menger, projectively-rothberger, projectively-hurewicz, projectively-gamma]}
status: lean
lean: TopologyByExample.Projectively.image
---
## Statement

Consider the following five properties.

* [projectively σ-compact](../properties/projectively-sigma-compact.md)
* [projectively Menger](../properties/projectively-menger.md)
* [projectively Rothberger](../properties/projectively-rothberger.md)
* [projectively Hurewicz](../properties/projectively-hurewicz.md)
* [projectively γ](../properties/projectively-gamma.md)

Each of them passes to continuous images.

## Proof

Given a continuous surjection $p:X\to Y$ and any continuous surjection
$f:Y\to Z$ onto a separable metrizable space, $f\circ p$ presents $Z$
as a continuous image of $X$. Thus the required covering property of
$Z$ follows from the corresponding projective property of $X$. $\blacksquare$
