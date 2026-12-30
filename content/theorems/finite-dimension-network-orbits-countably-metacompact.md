---
name: Countable metacompactness from periodic homeomorphisms and a network in finite dimension
kind: implication
hypotheses: [finite-dimensional, sigma-locally-finite-network, finitely-many-orbits, torsion-homeomorphism-group]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countablyMetacompact_of_torsion
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md)
with a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
If $X$ has [finitely many orbits](../properties/finitely-many-orbits.md)
and a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md),
then $X$ is [countably metacompact](../properties/countably-metacompact.md).

## Proof

The conditions on the homeomorphism group in finite dimension give
[compact point closures](finite-dimension-orbit-point-closures.md).
Apply the [point closure criterion](finite-dimension-network-countable-metacompactness.md).
$\blacksquare$
