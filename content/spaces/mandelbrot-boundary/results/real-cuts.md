---
name: 'Separation on the real line'
status: lean
lean: TopologyByExample.mandelbrot_real_separation
order: 10
---
## Statement

For real $-2<t<1/4$ on $B$, the point $1/4$ is outside the component of $-2$
in $M\setminus\{t\}$.

## Proof

Suppose the endpoints were in the same component. The punctured set is locally
arc connected by [local connectedness](../../mandelbrot-set/locally-connected.md),
local compactness and metrizability. There would be an arc joining the endpoints
in $M$ avoiding $t$. Take the first real point to the right of $t$ on this arc
and the last real point to the left before it. These exist since the arc is compact
and misses $t$. Between them lies a subarc with interior entirely in one open
half-plane. Reflection in the real axis preserves $M$ by the orbit formula.
The subarc and its reflection form a Jordan curve surrounding $t$.
Indeed the two half-plane arcs can be deformed to complementary semicircles
with fixed endpoints, avoiding $t$, so the winding number is nonzero.
The bounded side must lie in $M$, because the
[exterior](../../mandelbrot-exterior/connected.md) is connected and unbounded.
This would put $t$ in the interior. $\blacksquare$
