---
name: Projective covering properties on extensions of countable extent
kind: general
concerns: {properties: [projectively-sigma-compact, projectively-menger, projectively-hurewicz, projectively-rothberger, projectively-gamma, countable-extent]}
status: lean
lean: TopologyByExample.Projectively.IsolatedRetraction.lift
---
## Statement

Suppose $p:E\to X$ is continuous with a continuous section $i:X\to E$.
Every point outside $i[X]$ is isolated. Suppose also that $p$ has a section
$s:X\to E$ whose values are closed isolated points.

If $E$ has [countable extent](../properties/countable-extent.md), then each of the
[five projective covering properties](projective-selection-continuous-images.md)
passes from $X$ to $E$.

## Proof

Let $f:E\to Y$ be a continuous surjection onto a separable
metrizable space. The maps $f$ and $f\circ i\circ p$ agree at all
nonisolated points. By the [countable disagreement theorem](countable-extent-disagreement.md)
the exceptional set is countable. Thus $Y$ is covered by the image of
$X$ under $f\circ i$ and a [countable remainder](projective-selection-countable-remainder.md),
which suffices for each property. $\blacksquare$

## Remark

Each property also passes from $E$ to $X$ by the continuous surjection $p$.
