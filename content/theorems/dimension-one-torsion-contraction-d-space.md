---
name: Semilocal contractibility, discrete kernels and torsion in dimension at most one
kind: implication
hypotheses: [semilocally-contractible, dim-at-most-one, countably-paracompact, van-douwen-d-space]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1)
  (fun _ s ↦ TopologyByExample.CountablyParacompactSpace.compactClosure_of_dSpace h4 (isCompact_range s.continuous))
---
## Statement

Let $X$ have [covering dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
If $X$ is [countably paracompact](../properties/countably-paracompact.md) and
a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md),
then its [fundamental group is torsion-free](../properties/torsion-free-fundamental-group.md)
at every basepoint.

## Proof

Each singular simplex has compact image. By countable paracompactness
its [closure is countably compact](countably-paracompact-compact-closure-countably-compact.md).
Take an ambient open cover of this closure $F$. Assign a covering
member to each point in $F$ and the open complement of $F$ to
every other point. A closed discrete kernel meets $F$ in a closed
discrete set, which is finite by countable compactness. The members
assigned to these finitely many points cover $F$, so $F$ is compact.

A neighbourhood whose inclusion is nullhomotopic sends every
loop to a nullhomotopic loop in $X$. Hence paths in its interior
with the same endpoints are homotopic in $X$ relative to them.
Apply the [path criterion](dimension-one-refined-path-torsion.md). $\blacksquare$
