---
name: 'A countable union of disjoint planes'
status: lean
lean: TopologyByExample.MandelbrotInterior.homeomorph_nat_prod_complex
order: 7
---
## Statement

$U$ is homeomorphic to $\mathbb N\times\mathbb C$ with $\mathbb N$ discrete.

## Proof

The complement of $U$ is the closure of the [connected exterior](../../mandelbrot-exterior/connected.md).
It is connected and unbounded. The complement of each component remains connected
because the boundary of every other component is nonempty and lies outside $U$.
Each component is a bounded plane domain with connected complement in the sphere,
so the Riemann mapping theorem gives a homeomorphism to an open disc, hence to the plane.

Each component is open and contains a point with rational coordinates. There are at
most countably many. The [real centres](real-centres.md) have distinct periods and
lie in distinct components by [uniqueness](unique-centre.md). Number all the components
by $\mathbb N$ and use their homeomorphisms to the plane on the respective open sets. $\blacksquare$
