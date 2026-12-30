---
name: Nontrivial point stabilizers in strongly locally homogeneous T₀ spaces
kind: implication
hypotheses: [at-least-three-points, strongly-locally-homogeneous, t0]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.LocalMotions.nontrivial_stabilizers
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[T₀](../properties/t0.md) space with [at least three points](../properties/at-least-three-points.md)
has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Suppose only the identity fixes $x$. Then its stabilizer fixes every
point of its orbit, so the
[indistinguishability class of $x$ is open](slh-stabilizer-open-class.md).
By T₀ this class is $\{x\}$.

For any $y$ take an open neighbourhood $U$ of $y$ on which
autohomeomorphisms supported in $U$ act transitively. If $x\in U$,
one of them carries $x$ to $y$, so $y$ is isolated too. If $x\notin U$,
they all fix $x$ and are therefore identities, forcing $U=\{y\}$.

The space is discrete. Transposing two distinct points other than
$x$ now gives a nonidentity autohomeomorphism fixing $x$, a
contradiction. $\blacksquare$
