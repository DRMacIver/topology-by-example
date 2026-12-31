---
name: 'Pseudoradial hereditarily Lindelöf finite-dimensional spaces with countable fan tightness, periodic homeomorphisms and finitely many orbits are $k_1$-spaces'
kind: implication
hypotheses: [pseudoradial, hereditarily-lindelof, finite-dimensional, finitely-many-orbits, torsion-homeomorphism-group, countable-fan-tightness]
conclusion: k1-space
status: lean
lean: TopologyByExample.FanTightness.compact_test_orbits
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) and
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
If $X$ is [finite-dimensional](../properties/finite-dimensional.md) with
[finitely many orbits](../properties/finitely-many-orbits.md) and a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md),
then $X$ is a [$k_1$-space](../properties/k1-space.md).

## Proof

The orbit and group hypotheses in finite dimension give
[compact point closures](finite-dimension-orbit-point-closures.md).
Hence every closed irreducible subspace is
[compact](irreducible-fan-finite-dimension.md).
Apply the [criterion using closed irreducible subspaces](irreducible-fan-compact-tests.md). $\blacksquare$
