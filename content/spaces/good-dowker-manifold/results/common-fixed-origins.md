---
name: A club of fixed origins for countably many homeomorphisms
status: lean
lean: TopologyByExample.ChartGood.fixed_origins
order: 50
---
## Statement

For any countable family of self-homeomorphisms of
[Good’s Dowker manifold](../index.md) there is a closed unbounded
$C\subseteq\omega_1$ such that each $o_\alpha$ with
$\alpha\in C\setminus\{0\}$ is fixed by every member of the family.

## Proof

Write $\pi_1$ and $\pi_2$ for longitude and height. For any
homeomorphism $h$, the longitude $\pi_1(h(p))$ tends to the long
end as $\pi_1(p)$ does. Indeed the points of longitude at most $b$
lie in a single second-countable stage. Its inverse image under
$h$ is separable and so has bounded longitude, since every countable
subset of the long ray is bounded.

By [uniform stabilization](../../../theorems/long-order-uniform-stabilization.md),
on a final strip $\pi_2(h(x,t))$ depends only on $t$. This value
cannot be one for any $t$. Otherwise the whole connected horizontal
tail at height $t$ maps into the attached intervals. Its longitudes
would form a connected unbounded subset of the ordinal cuts, which
is impossible. Thus points on a final strip stay in the strip.
Applying the same argument to $h^{-1}$, and using escape of longitude
again, shows that sufficiently far out points of height one stay at
height one. A single bound works for all the given homeomorphisms
since there are only countably many.

By the [common fixed point theorem for ordered spaces](../../../theorems/long-order-common-fixed-points.md)
applied to $(x,t)\mapsto\pi_1(h(x,t))$, there are arbitrarily large
$x$ with $\pi_1(h(x,t))=x$ for all $h$ in the family and all $t$.
These equalities define a closed set of longitudes. Intersecting it
above the common bound with the closed unbounded set of ordinal cuts
gives a club of indices $\alpha$.

Fix such an $\alpha$. As $t\uparrow1$, the points $(c_\alpha,t)$
tend to $o_\alpha$. Their images lie on the same vertical, and by
continuity their heights tend to the height of $h(o_\alpha)$, which
is one. Thus the images tend to $o_\alpha$ as well. Uniqueness of
limits gives $h(o_\alpha)=o_\alpha$. $\blacksquare$
