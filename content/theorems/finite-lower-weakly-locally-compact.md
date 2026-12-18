---
name: Weak local compactness on the subspace of singletons
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.t2, ~result.weakly-locally-compact, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.FiniteLower.weaklyLocallyCompact_of_extension
lean_proof: 'fun h k ↦ @TopologyByExample.FiniteLower.weaklyLocallyCompact_of_extension X _ h k'
---
## Statement

Suppose $X$ is [Hausdorff](../properties/t2.md). If its
[finite lower Vietoris hyperspace](../operators/finite-lower.md) is
[weakly locally compact](../properties/weakly-locally-compact.md),
then so is $X$.

## Proof

The [singleton embedding](finite-lower-frechet-urysohn.md) has closed
image. Indeed, if $A$ contains distinct points, take disjoint open
neighbourhoods $U,V$ of those points. The neighbourhood $H(U)\cap H(V)$
of $A$ contains no singleton. Intersecting a compact neighbourhood of
a singleton with this closed image gives a compact neighbourhood in
the image. $\blacksquare$
