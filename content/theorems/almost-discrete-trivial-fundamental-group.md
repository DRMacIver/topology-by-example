---
name: 'Fundamental groups of almost discrete spaces are trivial'
kind: general
concerns:
  properties: [almost-discrete, finite-fundamental-group, abelian-fundamental-group, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.fundamental
---
## Statement

The fundamental group of an [almost discrete](../properties/almost-discrete.md) space is trivial
at every basepoint.

## Proof

There is a [homotopy equivalence](almost-discrete-homotopy-equivalence.md)
from $X$ to a nonempty totally separated space $Y$. It induces an
isomorphism on fundamental groups at every basepoint. Every loop in $Y$
is constant, since its image is connected. $\blacksquare$
