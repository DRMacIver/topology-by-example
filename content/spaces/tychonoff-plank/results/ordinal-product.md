---
name: 'The plank is the product of the ordinal spaces $\omega_1 + 1$ and $\omega + 1$'
status: lean
lean: TopologyByExample.TychonoffPlank.exists_homeomorph_ordinal
order: 2
---
## Statement

Let $[0, \omega_1]$ be the one-point compactification of the space $\omega_1$ of countable
ordinals, and give the set of ordinals at most $\omega_1$ its order topology. Then the plank
$T = [0, \omega_1] \times [0, \omega]$ is homeomorphic to the product of the ordinals at most
$\omega_1$ with $[0, \omega]$, by a map that fixes the first coordinate of every point whose
first coordinate is a countable ordinal, sends the first coordinate $\infty$ to the ordinal
$\omega_1$, and leaves the second coordinate unchanged.

## Proof

A product of homeomorphisms is a homeomorphism, so it is enough to treat the first factor,
taking the identity on the second. By
[the description of $[0, \omega_1]$ as an ordinal space](../../omega-one-plus-one/results/ordinal-space.md),
the map that fixes each countable ordinal and sends $\infty$ to $\omega_1$ is a
homeomorphism from the one-point compactification of $\omega_1$ to the ordinals at most
$\omega_1$ with the order topology. $\blacksquare$
