---
name: 'Under $\mathsf{OCA}$, Suslinian fibres with second-countable subcontinua give local path connectedness'
kind: general
status: lean
axioms: [oca]
lean: TopologyByExample.Crossing.locallyPathConnectedSpace_of_suslinian_subcontinua
concerns:
  properties: [compact, t2, locally-connected, perfectly-normal, metrizable, second-countable, locally-path-connected]
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md). Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md),
[locally connected](../properties/locally-connected.md),
[perfectly normal](../properties/perfectly-normal.md) space
and $p:X\to Y$ a continuous map to a [metrizable](../properties/metrizable.md) space.
Suppose each subcontinuum in any one fibre is [second countable](../properties/second-countable.md), and
in each fibre every family of disjoint nondegenerate subcontinua is
countable. Then $X$ is [locally path connected](../properties/locally-path-connected.md). Here a subcontinuum is a nonempty
compact connected subset and it is nondegenerate if it has two
distinct points.

## Proof

Take points $x,z$ in a connected open set $W$. Choose a
[monotone projection](perfect-compact-monotone-projection.md)
$q$ saturating $W$ and all inverse images under $p$ of a countable
base of $p[X]$. Each fibre of $q$ is then a subcontinuum of a fibre
of $p$, so it is second countable and inherits the disjointness bound.
The compact metric image of $q$ is locally connected since components
of open sets have open preimages, being unions of components of open
sets. Hence it is [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md).

Join $q(x)$ and $q(z)$ by a path in the connected open set $q[W]$.
Its image $L$ is locally connected as a quotient of the interval.
The [compact sets meeting the nondegenerate fibres](oca-compact-suslinian-lifts.md)
allow us to apply the [lifting lemma](compact-lift-of-connected-set.md)
to $L$, $W$ and $\{x,z\}$, using a whole $q$-fibre for each pair
over one point. This puts $x,z$ together in a connected second-countable
subspace of $W$. Now the [crossing criterion](oca-connected-crossings.md)
gives the conclusion. $\blacksquare$
