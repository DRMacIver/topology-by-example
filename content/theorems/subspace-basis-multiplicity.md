---
name: 'Bases of bounded multiplicity in subspaces'
kind: general
concerns:
  properties: [point-countable-base, point-finite-base, locally-countable-base, locally-finite-base, sigma-discrete-base, sigma-disjoint-base, sigma-point-finite-base, sigma-locally-countable-base]
status: lean
lean: TopologyByExample.BasisMultiplicity.HasBase.of_isInducing
---
## Statement

Point-finite, point-countable, locally finite and locally countable
bases restrict to bases of the same kind on every subspace.
The same holds for σ-discrete, σ-disjoint, σ-point-finite,
σ-locally finite and σ-locally countable bases.

More generally, each of these conditions pulls back along a map
$f:X\to Y$ inducing the topology of $X$.

## Proof

Take inverse images of all members of the given base. They form
a base since every open subset of $X$ is an inverse image of
an open subset of $Y$. Keep the same families when there is a
decomposition into countably many families.

An inverse image containing $x$ comes from a set containing $f(x)$.
An inverse image meeting $f^{-1}(V)$ comes from a set meeting
$V$, and $f^{-1}(V)$ is a neighbourhood of $x$ if $V$ is a
neighbourhood of $f(x)$. Thus neither the pointwise bounds
nor the local bounds increase, including the bound of one
for disjoint or discrete families. $\blacksquare$
