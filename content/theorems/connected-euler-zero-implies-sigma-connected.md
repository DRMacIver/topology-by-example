---
name: Connected spaces of Euler characteristic zero are σ-connected
kind: implication
hypotheses: [connected, euler-characteristic-zero]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.RadialMore.sigmaConnected_of_euler
---
## Statement

Every [connected](../properties/connected.md) space with
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
is [σ-connected](../properties/sigma-connected.md).

## Proof

The hypothesis includes finite dimensionality of $H_0(X;\mathbb Q)$,
which has the path components as a basis. In a countable partition into
closed sets, [each path component lies in one part](path-connected-implies-sigma-connected.md).
There are therefore only finitely many nonempty parts. Each is clopen,
so connectedness forces the partition to be trivial. $\blacksquare$
