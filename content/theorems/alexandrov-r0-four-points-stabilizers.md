---
name: Nontrivial stabilizers in Alexandrov R₀ spaces
kind: implication
hypotheses: [r0, alexandrov, at-least-four-points]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.stabilizers_r0
---
## Statement

An [Alexandrov](../properties/alexandrov.md) [R₀](../properties/r0.md)
space with [at least four points](../properties/at-least-four-points.md)
has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Suppose $p$ has trivial stabilizer. No two distinct points other than
$p$ are indistinguishable, since interchanging them would fix $p$.
The indistinguishability class of $p$ therefore contains at most
two points, and every other class is a singleton.

In an Alexandrov R₀ space each class is both the least open
neighbourhood and the closure of each of its points. Thus there
are two clopen singletons outside the class of $p$. Their
transposition is a nonidentity homeomorphism fixing $p$, a
contradiction. $\blacksquare$
