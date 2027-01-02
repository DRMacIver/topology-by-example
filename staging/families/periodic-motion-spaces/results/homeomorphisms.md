---
name: The homeomorphism group is the group of motions
order: 9
status: lean
lean: TopologyByExample.PeriodicMotion.Space.homeomorphisms
---
## Statement

Every motion is a continuous map $X\to X$, every homeomorphism of $X$ is given by a motion, and
different motions are different maps.

## Proof

The first two assertions are property 2 of [the topologies](topologies.md). Let
$g\ne h$ be motions. Since the colouring $c$ is rich, there is a point $x$ with
$c(gx)=(1,0)$ and $c(hx)=(0,0)$. So $gx\ne hx$. $\blacksquare$
