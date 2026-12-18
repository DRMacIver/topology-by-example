---
name: 'Dispersion at the common apex'
kind: transfer
operator: knaster-bouquet
clauses:
  - [~arg1.totally-disconnected, result.has-dispersion-point]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.hasDispersionPoint
lean_proof: "fun _ ↦ inferInstance"
---
## Statement

If $X$ is totally disconnected, the apex of its [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md)
is a [dispersion point](../properties/has-dispersion-point.md).

## Proof

The bouquet is [connected](knaster-bouquet-connected.md).
After removing the apex there is a continuous injection into
$X\times(K\setminus\{p\})$ sending each base point $x$ to $(x,b)$
and each petal point to its two coordinates. Continuity at the base
follows from the collar neighbourhoods. Both factors are totally
disconnected by the hypothesis and the
[dispersion property of the fan](../spaces/knaster-kuratowski-fan/results/dispersion-point.md).
Thus every connected subset of the punctured bouquet has at most one point. $\blacksquare$
