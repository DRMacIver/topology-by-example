---
name: Countable remainders and projective covering properties
kind: general
concerns: {properties: [projectively-sigma-compact, projectively-menger, projectively-rothberger, projectively-hurewicz, projectively-gamma]}
status: lean
lean: TopologyByExample.Projectively.Stable.of_remainder
---
## Statement

Suppose $f:X\to Y$ is continuous and $Y\setminus f[X]$ is countable.
Each of the [five projective covering properties](projective-selection-continuous-images.md)
passes from $X$ to $Y$.

## Proof

If $X$ is empty, $Y$ is countable and hence
[functionally countable](countable-implies-functionally-countable.md).
All its metrizable images are countable and have the required covering
properties. Otherwise adjoin to $f$ the constant maps from $X$ to the
points of $Y\setminus f[X]$, repeating maps if necessary. Apply the
[theorem on countably many images](projective-selection-countable-images.md). $\blacksquare$
