---
name: Connected spaces with finitely generated homology are σ-connected
kind: implication
hypotheses: [connected, finitely-generated-homology]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.RadialMore.sigmaConnected_of_fg
---
## Statement

Every [connected](../properties/connected.md) space with
[finitely generated total homology](../properties/finitely-generated-homology.md)
is [σ-connected](../properties/sigma-connected.md).

## Proof

The group $H_0(X;\mathbb Z)$ is free abelian on the path components of
$X$. Finite generation therefore gives only finitely many path components.
In a countable partition into closed sets, [each path lies in a single
part](path-connected-implies-sigma-connected.md). Thus there are only
finitely many nonempty parts. Each is open since its complement is a
finite union of closed sets. Connectedness allows at most one such part. $\blacksquare$
