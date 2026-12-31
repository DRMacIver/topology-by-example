---
name: 'Products of translations at distinct nonzero speeds have every forward orbit dense'
order: 2
status: lean
lean: TopologyByExample.ShiftOrbit.dense_forward
---
## Statement

Let $I$ be a set and $(k_i)_{i\in I}$ a family of
distinct nonzero integers. Every forward orbit of the
homeomorphism
$$
(x_i)_{i\in I}\longmapsto(x_i+k_i)_{i\in I}
$$
of $X^I$ is dense. For all integers $b$ and $k\ne0$ the progression
$\{b+kn:n=0,1,2,\ldots\}$ is dense in $X$.

## Proof

The $n$th iterate has coordinates $x_i+k_i n$. The linear
polynomials $k_i t$ are distinct members of $\mathcal P$.
Project the [dense tuple](polynomial-tuples.md) onto these
coordinates. Its image is dense since coordinate projection
is continuous and onto. Translating the coordinates independently
by the $x_i$ is a homeomorphism, preserving density. One coordinate
gives the progression assertion. $\blacksquare$
