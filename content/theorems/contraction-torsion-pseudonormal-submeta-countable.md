---
name: Semilocal contractibility, submetacompactness with a countable homeomorphism group and torsion
kind: implication
hypotheses: [semilocally-contractible, finite-dimensional, aspherical, pseudonormal, submetacompact, countable-homeomorphism-group]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1)
  (fun _ s ↦ TopologyByExample.SmallClassRetraction.compactClosure_submeta_countable (isCompact_range s.continuous))
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[semilocally contractible](../properties/semilocally-contractible.md).
Suppose also that $X$ is
[pseudonormal](../properties/pseudonormal.md) and
[submetacompact](../properties/submetacompact.md).
Assume its [homeomorphism group](../properties/countable-homeomorphism-group.md) is countable.
Then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Every singleton closure is compact. For a cover of $\overline{\{x\}}$
by ambient open sets, add its complement. A refinement in which
only finitely many members contain $x$ gives a finite subcover,
since every open set meeting the closure contains $x$.

Each indistinguishability class is countable, since transposing any
of its points with a fixed member gives a homeomorphism.
By [pseudonormality and countable classes](pseudonormal-countable-classes-compact-closures.md)
every compact set has compact closure.
In particular every singular simplex has image with compact closure.
Apply the [path refinement criterion](aspherical-refined-path-torsion.md). $\blacksquare$
