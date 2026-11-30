---
name: The topology is finer than the Euclidean topology
status: lean
lean: TopologyByExample.HalfDisc.continuous_toPlane
order: 1
---
## Statement

The inclusion of the half-disc topology into the plane $\mathbb{R}^2$ with its Euclidean topology
is continuous.

## Proof

Let $V$ be Euclidean open. A point of $V \cap H$ is the centre of a Euclidean disc inside $V \cap H$.
If $(x, 0) \in V$, then $V$ contains the Euclidean disc of some radius $r$ about $(x, 0)$, and so
$H_r(x)$. $\blacksquare$
