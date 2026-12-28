---
name: 'A criterion for ω-resolvability from a σ-locally finite $\pi$-base'
kind: general
concerns:
  properties: [sigma-locally-finite-pi-base, omega-resolvable]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.omegaResolvable_iff
---
## Statement

A space with a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
is [ω-resolvable](../properties/omega-resolvable.md) if and only
if every nonempty open set is infinite.

## Proof

Every nonempty open set meets each of a sequence of disjoint
dense sets in a different point. Conversely, suppose every nonempty
open set is infinite. Write the $\pi$-base as the union of locally
finite families $\mathcal B_n$.

Enumerate all pairs $(n,k)\in\mathbb N^2$. At the stage for $(n,k)$,
choose in each member of $\mathcal B_n$ a point that was not chosen
at any earlier stage, and give all these points colour $k$.

This is possible because the set of points chosen at any one
stage is locally finite by local finiteness of the family. The
union of the sets from the finitely many earlier stages is again
locally finite. Each member of $\mathcal B_n$ contains a nonempty
open subset meeting that union in only finitely many points,
and this open subset is infinite.

Thus the colour classes are disjoint, and each meets every member
of the $\pi$-base, so is dense. $\blacksquare$
