---
name: Removing an unstable point from the image of a Menger cylinder
kind: general
concerns:
  properties: [menger, metrizable]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.cylinder_of_menger
---
## Statement

Let $a$ be a [homotopically unstable point](unstable-point-localization.md)
of a metric space $X$ and $Y$ a [Menger space](../properties/menger.md).
Every continuous map $Y\times I\to X$ can be deformed to miss $a$
at all positive times.

## Proof

The projection to $Y$ is closed with compact fibres. For each open
cover of the cylinder the open sets of points whose fibres lie in
a given finite union of members cover $Y$. Finite selections for
these covers of $Y$ lift to finite selections for the original covers,
so $Y\times I$ is Menger.

Run the [successive small deformations](menger-unstable-point.md)
starting with the given map in place of the identity. The increasing
covers that record the distance of each track from $a$ are now
covers of $Y\times I$. The same Menger selections ensure local
stabilization at positive times and the same displacement bounds
give uniform convergence. $\blacksquare$
