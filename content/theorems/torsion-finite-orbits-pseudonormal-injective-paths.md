---
name: Injective paths in pseudonormal spaces under periodic homeomorphisms
kind: implication
hypotheses: [finitely-many-orbits, torsion-homeomorphism-group, pseudonormal, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.OrbitMinima.paths
---
## Statement

Every [connected](../properties/connected.md),
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
[pseudonormal](../properties/pseudonormal.md) space with
[finitely many orbits](../properties/finitely-many-orbits.md)
and a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

The [compact point closure argument](torsion-finite-orbits-pseudonormal-compact-closures.md)
shows that every singleton closure is compact and every class of
topologically indistinguishable points is finite. Hence the
[path splicing criterion](pseudonormal-countable-classes-injective-paths.md)
applies. $\blacksquare$
