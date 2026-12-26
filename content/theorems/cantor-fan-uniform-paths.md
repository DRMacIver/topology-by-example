---
name: Continuous images of the Cantor fan
kind: general
concerns:
  spaces: [cantor-set]
  operators: [one-point-compactification]
  properties: [compact, metrizable, path-connected]
status: lean
lean: TopologyByExample.UniformPaths.uniformlyPathwiseConnected_iff_cantorFanImage
---
## Statement

Let $C$ be the [Cantor set](../spaces/cantor-set/index.md). The
**Cantor fan** is the quotient of $C\times[0,1]$ obtained by
collapsing $C\times\{1\}$ to one point, equivalently the
[one-point compactification](../operators/one-point-compactification.md)
of $C\times[0,1)$.

A nonempty compact metric space $X$ is a continuous image of this fan
if and only if it is **uniformly pathwise connected** in the following
sense. For each $x,y\in X$ there is a family of paths from $x$ to $y$
whose images cover $X$ and which have
[uniformly bounded numbers of subdivisions](equicontinuous-path-reparametrization.md)
at every positive bound on oscillation.

## Proof

Suppose first that such families exist. Take both endpoints equal to
a fixed $a\in X$. [Reparametrize](equicontinuous-path-reparametrization.md)
the paths to obtain an equicontinuous family. Its closure in the
uniform metric is compact by Arzelà–Ascoli, and every path in the
closure still has both endpoints $a$. By the Hausdorff–Alexandroff
theorem this nonempty compact metric family is the continuous image
of $C$. Evaluation gives a continuous surjection $C\times[0,1]\to X$
constant on $C\times\{1\}$ and hence a surjection from the fan.

Conversely, given the surjection, take paths from $x$ and $y$ to the
image of the vertex along two fixed spokes. Travel from $x$ to the
vertex image, out and back along a variable spoke, and then to $y$.
The resulting paths cover $X$. Their joint parametrization on the
compact metric space $C\times[0,1]$ is uniformly continuous, so a
single sufficiently fine equal subdivision works for every spoke.
$\blacksquare$
