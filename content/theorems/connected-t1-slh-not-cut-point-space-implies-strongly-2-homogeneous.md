---
name: Strong two-homogeneity from a connected point complement
kind: implication
hypotheses: [connected, t1, strongly-locally-homogeneous, ~cut-point-space]
conclusion: strongly-2-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_of_not_cutPointSpace
---
## Statement

Every connected $T_1$ [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space that is not a [cut-point space](../properties/cut-point-space.md)
is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

There is nothing to prove for the empty space. Otherwise some point
has connected complement. Strong local homogeneity gives
[open orbits](slh-implies-open-orbits.md), so the space is
[homogeneous](open-orbits-connected-implies-homogeneous.md) by connectedness.
It follows that every point has connected complement.

Given two ordered pairs of distinct points, use homogeneity to send the
first point of the first pair to the first point $p$ of the second.
The homeomorphisms fixing $p$ have open orbits on $X\setminus\{p\}$.
Indeed, this complement is open, so around each of its points there is
a basic neighbourhood on which homeomorphisms fixing the exterior act
transitively. Since the complement is connected, there is just one orbit.
A homeomorphism fixing $p$ can therefore move the second point into
place. $\blacksquare$
