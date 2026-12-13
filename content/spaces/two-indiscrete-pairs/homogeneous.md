---
value: true
status: lean
lean: TopologyByExample.PolishSpaces.sum_homogeneous_of_homogeneous_self
lean_proof: >-
  @TopologyByExample.PolishSpaces.sum_homogeneous_of_homogeneous_self _ _
  (@TopologyByExample.PolishSpaces.bihomogeneous_homogeneous _ _
  (@TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous _ _
  TopologyByExample.indiscrete_stronglyTwoHomogeneous))
---
## Proof

Given two points, first interchange the summands if necessary to bring
the first point into the summand of the second. A permutation within
that summand then takes the first point to the second. Both operations
are homeomorphisms since the open sets are precisely the unions of
summands. $\blacksquare$
