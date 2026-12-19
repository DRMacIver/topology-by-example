---
name: 'Under $\mathsf{OCA}$, light real maps on closed pieces of fibres give local path connectedness'
kind: general
status: lean
axioms: [oca]
lean: TopologyByExample.Crossing.locallyPathConnectedSpace_of_piecewise_light
concerns:
  properties: [compact, t2, locally-connected, perfectly-normal, metrizable, totally-disconnected, locally-path-connected]
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md). Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md),
[locally connected](../properties/locally-connected.md),
[perfectly normal](../properties/perfectly-normal.md) space
and $p:X\to Y$ continuous with $Y$ [metrizable](../properties/metrizable.md). Suppose each fibre
is covered by a sequence of closed subsets of $X$, each admitting
a continuous real function with [totally disconnected](../properties/totally-disconnected.md)
level sets and countable level sets at a dense set of heights in
$\mathbb R$. Then $X$ is [locally path connected](../properties/locally-path-connected.md).

## Proof

On each piece choose a countable dense set of real heights with
countable inverse images. Their union of level sets is countable
and [meets every nondegenerate connected subset](light-real-countable-levels.md)
of the piece. The [closed cover theorem](continuumwise-density-closed-covers.md)
gives a countable set meeting every nondegenerate subcontinuum of
the fibre. Apply the [countable transversal criterion](oca-countable-transversal-fibres.md). $\blacksquare$
