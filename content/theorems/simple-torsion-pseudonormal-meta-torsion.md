---
name: Simply connected neighbourhoods, meta-Lindelöfness with a torsion homeomorphism group and torsion
kind: implication
hypotheses: [weakly-locally-simply-connected, finite-dimensional, aspherical, pseudonormal, meta-lindelof, countably-metacompact, torsion-homeomorphism-group]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1)
  (fun _ s ↦ TopologyByExample.SmallClassRetraction.compactClosure_meta_torsion (isCompact_range s.continuous))
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
Suppose also that $X$ is
[pseudonormal](../properties/pseudonormal.md),
[meta-Lindelöf](../properties/meta-lindelof.md) and
[countably metacompact](../properties/countably-metacompact.md).
Assume its [homeomorphism group](../properties/torsion-homeomorphism-group.md) is torsion.
Then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Every singleton closure is compact. For a countable cover of
$\overline{\{x\}}$, add the complement to the ambient open sets
and take a point-finite refinement. The members containing $x$
cover the closure, proving countable compactness. For arbitrary
covers a point-countable refinement similarly gives a countable
subcover, which reduces to a finite one.

Each indistinguishability class is finite. Otherwise choose distinct
$x_n$ in one class for $n\in\mathbb Z$. Shifting $x_n$ to $x_{n+1}$
and fixing other points gives a homeomorphism of infinite order.
By [pseudonormality and countable classes](pseudonormal-countable-classes-compact-closures.md)
every compact set has compact closure.
In particular every singular simplex has image with compact closure.
Apply the [path refinement criterion](aspherical-refined-path-torsion.md). $\blacksquare$
