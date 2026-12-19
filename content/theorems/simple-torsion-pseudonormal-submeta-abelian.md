---
name: Simply connected neighbourhoods, submetacompactness with an abelian homeomorphism group and torsion
kind: implication
hypotheses: [weakly-locally-simply-connected, finite-dimensional, aspherical, pseudonormal, submetacompact, abelian-homeomorphism-group]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1)
  (fun _ s ↦ TopologyByExample.SmallClassRetraction.compactClosure_submeta_abelian (isCompact_range s.continuous))
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
Suppose also that $X$ is
[pseudonormal](../properties/pseudonormal.md) and
[submetacompact](../properties/submetacompact.md).
Assume its [homeomorphism group](../properties/abelian-homeomorphism-group.md) is abelian.
Then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Every singleton closure is compact. For a cover of $\overline{\{x\}}$
by ambient open sets, add its complement. A refinement in which
only finitely many members contain $x$ gives a finite subcover,
since every open set meeting the closure contains $x$.

Each indistinguishability class has at most two points, since
transpositions of three indistinguishable points give noncommuting
homeomorphisms.
By [pseudonormality and countable classes](pseudonormal-countable-classes-compact-closures.md)
every compact set has compact closure.
In particular every singular simplex has image with compact closure.
Apply the [path refinement criterion](aspherical-refined-path-torsion.md). $\blacksquare$
