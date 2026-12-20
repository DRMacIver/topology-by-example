---
value: true
status: lean
lean: TopologyByExample.UniformSpikes.few
lean_proof: >-
  TopologyByExample.UniformSpikes.few (ℝ × Bool) false
---
Permute the arms and apply an interval homeomorphism preserving
the set of pole heights. This defines a homeomorphism when the
same change of height is used on every arm. More generally each
arm may use either of two such maps agreeing at the poles.
Continuity off the poles follows from the open sets on
[individual arms](compact.md). At a pole take a common interval
of heights small enough for both maps, using the
[neighbourhood description](compact.md). The inverse works the same way.

For any $0<t<1$, the map $u\mapsto u^{\log_{1/2}t}$ takes $1/2$ to $t$
and fixes both endpoints. Hence one point at each of the heights
$0,1/2,1$ suffices to meet all orbits. $\blacksquare$
