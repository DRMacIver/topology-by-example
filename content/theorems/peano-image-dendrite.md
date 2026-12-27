---
name: Peano images without circles
kind: general
concerns:
  properties: [compact, connected, locally-connected, second-countable, t2]
status: lean
lean: TopologyByExample.NoSimpleClosedCurve.dendrite_range
---
## Statement

Let $Y$ be a nonempty compact connected locally connected second
countable space. For any continuous map $f:Y\to X$ into a Hausdorff
space containing no simple closed curve, the image $f(Y)$ is a
[dendrite](dendrite-contractible.md).

## Proof

The image is nonempty, compact and connected. The map onto the
image is closed and quotient. The complements of images of
complements of finite unions of basic opens form a countable
base, by compactness of the fibres. Thus the image is metrizable.
Every component of an open set in the image has open preimage,
being a union of components of an open subset of $Y$. Hence the
image is locally connected. A simple closed curve in the image
would also be one in $X$. $\blacksquare$
