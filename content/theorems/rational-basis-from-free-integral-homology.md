---
name: 'A rational basis from free integral homology'
kind: general
concerns:
  properties: [euler-characteristic-zero, finitely-generated-homology]
status: lean
lean: TopologyByExample.HalfLineBridges.rational_basis
---
## Statement

Suppose $n>0$ and the integral singular homology group
$H_n(X;\mathbb Z)$ is free abelian with basis indexed by $I$.
Then $H_n(X;\mathbb Q)$ has a basis indexed by $I$.
In particular, if $I$ is infinite then $X$ fails the finiteness
condition for [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

The natural homomorphism from integral to rational homology in
degree $n$ identifies the latter with the localisation of the former
at the positive integers. Indeed, a positive integer multiple of
every rational cycle is integral by clearing denominators. If two
integral cycles differ by a rational boundary, multiply the bounding
chain by a common denominator to make it integral. The same multiples
of the two cycles therefore represent the same integral class.

It follows that the images of an integral basis span over
$\mathbb Q$. A rational relation among these images would give an
integral relation after clearing denominators and multiplying by a
further positive integer as above. Independence over $\mathbb Z$
forces all coefficients to be zero. $\blacksquare$
