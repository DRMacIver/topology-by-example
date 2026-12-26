---
name: Nullhomotopy for maps with trivial fundamental group image
kind: general
concerns: {properties: [aspherical, compact, cw-complex, path-connected, locally-path-connected]}
status: lean
lean: TopologyByExample.AsphericalCW.nullhomotopic_of_trivial
---
## Statement

Let $X$ be path connected and locally path connected, and let $Y$
be a compact aspherical CW complex. If a continuous $f:X\to Y$
induces the trivial homomorphism on $\pi_1$ at some point of $X$,
then $f$ is nullhomotopic.

## Proof

The lifting criterion gives a lift of $f$ to the universal cover
of the component containing its image. The cover is simply
connected and has vanishing higher homotopy groups by asphericity.
It has a CW structure lifted from $Y$, so Whitehead's theorem
makes it contractible. Compose a contraction of the lift with
the covering projection. $\blacksquare$
