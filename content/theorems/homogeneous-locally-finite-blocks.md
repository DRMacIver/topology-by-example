---
name: "Uniform finite blocks in homogeneous spaces"
kind: general
concerns: {properties: [locally-finite, homogeneous, indiscrete], operators: [kolmogorov-quotient]}
status: lean
lean: TopologyByExample.locallyFinite_homogeneous_iff
---
## Statement

A space is [locally finite](../properties/locally-finite.md) and
[homogeneous](../properties/homogeneous.md) if and only if its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) is discrete
and the space is homeomorphic to the product of that quotient and a
finite [indiscrete](../properties/indiscrete.md) space.

## Proof

The [least open neighbourhoods form a partition](locally-finite-homogeneous-implies-partition-topology.md).
They are the fibres of the quotient map. All are finite, and homogeneity
makes their cardinalities equal. Labelling each block by the same finite
set gives the product representation. For the empty space one can take
a one-point factor.

Conversely each fibre over the discrete factor is a finite open
neighbourhood of its points. A permutation of the discrete factor and
one of the indiscrete factor can send any chosen point to any other,
and their product is a homeomorphism. $\blacksquare$
