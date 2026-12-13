---
name: Every strongly locally homogeneous, uniquely homogeneous space is finite
kind: implication
hypotheses: [strongly-locally-homogeneous, uniquely-homogeneous]
conclusion: finite
status: lean
lean: TopologyByExample.SampleTrivialResolutions.finite_of_stronglyLocallyHomogeneous_uniquelyHomogeneous
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md), [uniquely homogeneous](../properties/uniquely-homogeneous.md) space is [finite](../properties/finite.md).

## Proof

If any basic open set $U$ supporting transitive autohomeomorphisms contains two distinct points $x, y$ and misses some point $z \notin U$, there is a homeomorphism $h$ fixing $z$ with $h(x) = y$, contradicting unique homogeneity. Otherwise every basic open set is empty, a singleton, or all of $X$. By homogeneity, $X$ is then either discrete or indiscrete; in either case every bijection is a homeomorphism, so if $X$ had three distinct points $a, b, c$, swapping $b$ and $c$ while fixing $a$ would contradict unique homogeneity. $\blacksquare$
