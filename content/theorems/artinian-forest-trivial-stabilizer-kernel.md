---
name: Closed discrete kernels in semiregular Artinian forests
kind: implication
hypotheses: [artinian, semiregular, completely-normal, ~r0, ~nontrivial-point-stabilizers]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.ArtinianSpace.kernel_of_forest
---
## Statement

A [semiregular](../properties/semiregular.md),
[completely normal](../properties/completely-normal.md)
[Artinian](../properties/artinian.md) space failing
[$R_0$](../properties/r0.md) is a [D-space](../properties/van-douwen-d-space.md)
if some point has [trivial stabilizer](../properties/nontrivial-point-stabilizers.md).

## Proof

The Kolmogorov quotient is [finite](finitely-many-open-sets-finite-kolmogorov-quotient.md)
since there are [finitely many open sets](artinian-semiregular-implies-finitely-many-open-sets.md).
Order it so that open sets are upper sets. It retains complete
normality and semiregularity. Failure of $R_0$ gives a strict
comparison. Take a minimal point $a$ below such a comparison.
The principal upper set $\uparrow a$ is clopen because the
predecessors of each point are linearly ordered. As in the
[proof for finite forests](rigid-finite-semiregular-forest.md),
the order on this open subspace admits a nonidentity automorphism.
It fixes $a$, the least point there. Extend by the identity outside
to get a nonidentity automorphism fixing every minimal point.

If there is a nonsingleton fibre, [triviality of a stabilizer](indiscrete-fibres-trivial-stabilizer.md)
makes it unique and forces every nonidentity automorphism of
the quotient to move it. Thus every minimal point has a singleton
fibre. Every quotient point lies above a minimal point, which
gives the [D-space property](indiscrete-fibres-closed-kernels.md).
$\blacksquare$
