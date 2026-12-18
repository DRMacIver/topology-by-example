---
name: "Excluding circles in monotone images"
kind: general
concerns: {properties: [compact, t2, connected, dim-at-most-one], spaces: [circle]}
status: lean
lean: TopologyByExample.MonotoneLight.noSimpleClosedCurve_of_monotone_lifts
---
## Statement

Let $p:A\to Y$ be a continuous surjection with connected fibres from
a compact space onto a Hausdorff space of [dimension at most one](../properties/dim-at-most-one.md).
If every continuous $A\to S^1$ has a continuous real argument, then $Y$
contains no copy of the [circle](../spaces/circle/index.md).

## Proof

Suppose $e:S^1\to Y$ embeds a circle. Its image is closed and $Y$
is compact Hausdorff, hence normal. By the [circle extension theorem](circle-extension-dimension-one.md),
the inverse of $e$ on its image extends to $h:Y\to S^1$.
Choose a real argument $g$ of $h\circ p$. On each fibre of $p$,
the image of $g$ lies in a translate of $2\pi\mathbb Z$ and is
connected, hence a singleton. Since $p$ is a closed surjection, $g$
descends continuously to $Y$. Composing the descended map with $e$
gives a continuous argument of the identity on $S^1$. It would be a
[continuous injection of the circle into the line](../spaces/circle/results/no-injection-into-line.md),
which is impossible. $\blacksquare$
