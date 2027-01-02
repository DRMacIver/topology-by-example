---
name: 'Splicing injective paths by separating closed points in the quotient'
kind: implication
hypotheses: [compact-point-closures, countable-closed-point-separation, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.paths
lean_proof: >-
  TopologyByExample.CountableClosedPointSeparation.paths h2 h1
---
## Statement

Let $X$ be [connected](../properties/connected.md) and
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
with [compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
Then $X$ is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Write $q:X\to Q$ for the quotient map. The quotient has
[compact point closures](kolmogorov-quotient-compact-point-closures.md).
If $(x,y)$ is in the closure of the diagonal, choose
[closed specialisations](compact-point-closures-closed-specialisations.md)
of $q(x)$ and $q(y)$. If distinct, they have disjoint open
neighbourhoods, whose preimages would be disjoint neighbourhoods of
$x$ and $y$. Thus they coincide. Any representative of this common
point is a specialisation of both $x$ and $y$ since every open
subset of $X$ is a preimage under $q$. Apply the
[path splicing argument](t0-submetacompact-collectionwise-hausdorff-connected-locally-injectively-path-connected-implies-injectively-path-connected.md). $\blacksquare$
