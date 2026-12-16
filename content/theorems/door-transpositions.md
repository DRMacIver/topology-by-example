---
name: Transposing points in a door space
kind: general
concerns: {properties: [door, finitely-many-orbits]}
status: lean
lean: TopologyByExample.DoorSpace.swap
---
## Statement

Let $x$ and $y$ be points in a [door space](../properties/door.md).
Suppose $\{x\}$ is open exactly when $\{y\}$ is open, and
$\{x\}$ is closed exactly when $\{y\}$ is closed.
Then the transposition of $x$ and $y$ is a homeomorphism.

## Proof

It suffices to show that the transposition sends open sets to
open sets, since it is its own inverse. Only sets containing just one
of $x,y$ change. By symmetry take an open set $U$ containing $x$
and missing $y$, and write $V=(U\setminus\{x\})\cup\{y\}$ for its image.

If $V$ is closed then $\{x\}=U\cap V^c$ is open, and
$\{y\}^c=U\cup V^c$ is open. By hypothesis both singletons are then
clopen, so $V$ is also open. If $V$ is not closed then it is open
by the door property. $\blacksquare$
