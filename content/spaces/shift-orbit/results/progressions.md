---
name: 'Products of translations with every forward orbit dense'
order: 2
status: lean
lean: TopologyByExample.ShiftOrbit.all_orbits_dense
---
## Statement

Let $I$ be any index set and $(k_i)_{i\in I}$ a family of
distinct nonzero integers. Every forward orbit of the
homeomorphism
$$
(x_i)_{i\in I}\longmapsto(x_i+k_i)_{i\in I}
$$
of $X^I$ is dense. In particular each infinite one-sided arithmetic
progression with nonzero step is dense in $X$.

## Proof

The $n$th iterate has coordinates $x_i+k_i n$. The linear
polynomials $k_i t$ are distinct members of $\mathcal P$.
Project the [dense tuple](polynomial-tuples.md) onto these
coordinates. Its image is dense since coordinate projection
is continuous and onto. Translating the coordinates independently
by the $x_i$ is a homeomorphism, preserving density. One coordinate
gives the progression assertion. $\blacksquare$
