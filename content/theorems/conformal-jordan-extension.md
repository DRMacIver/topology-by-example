---
name: 'Boundary correspondence for Jordan domains'
kind: general
concerns: {properties: [compact, locally-connected]}
status: lean
lean: TopologyByExample.exists_continuousOn_closedBall_bijOn_of_isJordanCurve
---
## Statement

Let $U$ be a bounded open subset of the complex plane whose boundary is a
Jordan curve. A holomorphic bijection $\phi$ from the open unit disc onto $U$
extends to a homeomorphism of the closed disc onto $\overline U$, taking the
circle onto $\partial U$.

## Proof

The closed complement of $U$ is locally connected. At points of the Jordan
boundary, attach short segments from nearby exterior points to nearest boundary
points, as in the [local connectedness criterion for filled sets](../families/filled-quadratic-julia-sets/results/local-connectedness.md).

Apply the continuous extension theorem for conformal disc maps with bounded
image and locally connected complement. The extension takes the circle onto
$\partial U$, by compactness and continuity of the inverse in $U$.

For injectivity, let $b\in\partial U$. Its fibre on the circle contains no
open arc, since reflection across such an arc would force $\phi$ to be constant.
If the fibre had at least two points, its complement on the circle would have
at least two components. These map into different components of
$\mathbb C\setminus(U\cup\{b\})$ by the
[lifting argument for external rays](../spaces/mandelbrot-boundary/results/accesses.md),
using the disc in place of its exterior and the sphere punctured at $b$ for
the lift. This is impossible since all their images lie in the connected
set $\partial U\setminus\{b\}$. Compactness now gives a homeomorphism. $\blacksquare$
