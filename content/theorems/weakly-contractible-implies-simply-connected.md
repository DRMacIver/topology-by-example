---
name: 'Weakly contractible spaces are simply connected'
kind: implication
hypotheses: [weakly-contractible]
conclusion: simply-connected
status: lean
lean: TopologyByExample.LocalHomotopy.simplyConnected_of_weak
---
## Statement

Every [weakly contractible](../properties/weakly-contractible.md)
space is [simply connected](../properties/simply-connected.md).

## Proof

The zero-sphere condition gives [path connectedness](weakly-contractible-implies-path-connected.md).
A loop $p$ at $x$ factors through the quotient of $[0,1]$ identifying
the endpoints, hence through the circle. A free contraction of the
resulting circle map traces a path $q$ from $x$ to the constant value.
The two routes around the homotopy square show that $p$ followed by
$q$ is homotopic to $q$ relative to the endpoints. Cancelling the class
of $q$ gives the trivial based loop class. $\blacksquare$
