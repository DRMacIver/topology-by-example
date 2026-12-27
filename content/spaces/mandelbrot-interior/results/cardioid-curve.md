---
name: 'The boundary of the main cardioid'
status: lean
lean: TopologyByExample.frontier_mainCardioid
order: 18
---
## Statement

The boundary in the plane of the component of zero in $U$ is
$$
\left\{\lambda/2-\lambda^2/4:|\lambda|=1\right\}.
$$

## Proof

The [component](cardioid.md) is the image of the open unit disc.
Continuity and compactness show that its closure is the image of the closed
unit disc. Distinct multipliers with the same image would sum to $2$,
which is impossible in the closed disc, by equality in the triangle
inequality. Removing the component from its closure gives the stated curve.

The curve lies in $\partial M$. Indeed the component is open in the plane
and closed relative to $U$, and its closure lies in $M$. $\blacksquare$
