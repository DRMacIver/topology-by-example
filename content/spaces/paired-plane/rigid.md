---
value: true
status: lean
lean: instance
---
The horizontal coordinate extends continuously over the blocks by
taking the constant value $u$ on $K_{(u,v)}$, since both endpoints
have this coordinate. Any continuous real function is constant on a
hyperconnected set. Thus an open hyperconnected subset cannot meet
the plane, as the horizontal coordinate varies on every nonempty
open subset of the plane.

A homeomorphism therefore takes each $K_s$ into a single block,
since distinct blocks are disjoint and open. The
[map classification for these blocks](../few-maps-limits/results/blocks.md)
forces it to fix $K_s$ pointwise.

The trace of $\overline{K_s}$ on the plane is exactly $\{p_s,q_s\}$.
Indeed, both endpoints are in the closure, and the complement of
$K_s\cup\{p_s,q_s\}$ is open. The plane is preserved, so each pair
is preserved. Intersecting the pairs for $(u,v)$ and $(u,v-1)$ fixes
$(u,v)$. Thus the restriction to the Hausdorff plane is the identity
on a dense subset and hence everywhere. $\blacksquare$
