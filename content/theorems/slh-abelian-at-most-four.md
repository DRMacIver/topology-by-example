---
name: A four-point bound under strong local homogeneity and commutativity
kind: general
concerns: {properties: [abelian-homeomorphism-group, strongly-locally-homogeneous, finite]}
status: lean
lean: TopologyByExample.LocalMotions.cardinal_le_four
---
## Statement

A [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has at most four points.

## Proof

If $g$ fixes $x$, commutativity gives $g(e(x))=e(g(x))=e(x)$
for every autohomeomorphism $e$. Thus the stabilizer of $x$ fixes
its orbit pointwise. It follows that every
[indistinguishability class is open](slh-stabilizer-open-class.md).

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
therefore discrete. By the [abelian criterion for indiscrete fibres](indiscrete-fibres-abelian.md),
every nonsingleton fibre has size two. The permutations of the quotient
preserving fibre sizes commute, and each fixes every point of the
quotient whose fibre has size two.

There is at most one two-point fibre, since two could be interchanged.
There are at most two singleton fibres, since on three of them two
transpositions sharing one point would fail to commute. This gives
the bound of four. $\blacksquare$
