---
name: Prime divisors of a finite fundamental group occur in odd homology
kind: general
concerns:
  properties: [aspherical, finite-fundamental-group, torsion-free-homology]
status: lean
lean: TopologyByExample.AveragedCones.prime_torsion_of_finite
---
## Statement

Let $X$ be [aspherical](../properties/aspherical.md) and suppose
$G=\pi_1(X,x)$ is finite at some $x\in X$. For every prime
divisor $p$ of $|G|$ there is an integer $k>0$ such that
$H_{2km-1}(X;\mathbb Z)$ has an element of order $p$ for every
positive integer $m$.

## Proof

Choose a subgroup $H$ of order $p$ by Cauchy's theorem. For the
identity quotient of $G$ the inclusion of $H$ supplies the lift
in the [prime-order subgroup criterion](aspherical-lifted-prime-torsion.md).
Take $k$ to be the number of left cosets in $G/H$ fixed by $H$.
At least the coset $H$ is fixed. $\blacksquare$
