---
value: true
status: lean
lean: TopologyByExample.ThreePointPairs.orbits
---
Each pair has a chart in the Hilbert cube. [Order its points locally](../hilbert-cube-pairs/results/double-covering.md)
and interleave their coordinates. By [homogeneity](../hilbert-cube/bihomogeneous.md) take
the pair to the centre of the cube. Inside the chart image choose
a basic neighbourhood of the centre with closure still in the
image. The [local motions](../hilbert-cube/countable-dense-homogeneous.md)
of the Hilbert cube carry the centre to
every sufficiently close point while fixing the complement of this
neighbourhood. Transport back and extend by the identity to obtain
compactly supported homeomorphisms of $X$.

Their orbits are open, so [path connectedness](../hilbert-cube-pairs/path-connected.md)
gives just one orbit on $X$.
Each motion extends fixing all three added points. Indeed, it
preserves countability of the exceptional set at $c$ and fixes a
whole tail since $f$ is bounded on the compact support. The same
holds for its inverse. Thus there are at most four orbits. $\blacksquare$
