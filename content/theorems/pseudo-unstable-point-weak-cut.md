---
name: A pseudo-unstable point cannot be a weak cut point
kind: general
concerns:
  properties: [continuum-space]
status: lean
lean: TopologyByExample.UnstablePoint.PseudoAvoids.isEnd
---
## Statement

A *weak cut point* of a [continuum](../properties/continuum-space.md)
$X$ is a point $p$ for which some two points of $X\setminus\{p\}$
lie together in no subcontinuum of $X\setminus\{p\}$.
No [pseudo-unstable point](pseudo-unstable-point-criterion.md)
of a continuum is a weak cut point.

## Proof

For any two points $x,y$ different from the pseudo-unstable point
$p$, apply the [compact subset theorem](pseudo-avoidance-compact-subsets.md)
to $\{x,y\}\subseteq X\setminus\{p\}$. It gives a compact connected
set containing both points and missing $p$. $\blacksquare$
