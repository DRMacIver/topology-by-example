---
name: 'Infinite integral rank obstructs vanishing Euler characteristic'
kind: general
concerns:
  properties: [euler-characteristic-zero, finitely-generated-homology]
status: lean
lean: TopologyByExample.LineBridges.finite_index
---
## Statement

If $n>0$ and $H_n(X;\mathbb Q)$ is finite-dimensional, every
linearly independent family in $H_n(X;\mathbb Z)$ is finite.
In particular an infinite independent family rules out
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
in the sense requiring finite Betti numbers.

## Proof

The images of independent integral classes are independent over
$\mathbb Q$. Indeed, a rational relation among them gives a
relation with integral coefficients by clearing denominators.
If the resulting integral cycle bounds a rational chain, multiply
by a common denominator of that chain. The resulting integral
cycle now bounds an integral chain. Independence of the original
classes forces every coefficient of the multiplied relation to
vanish, so the original rational relation was trivial. The claim
follows by finite dimensionality. $\blacksquare$
