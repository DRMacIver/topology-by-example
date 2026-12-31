---
name: 'Testing $\alpha$-implications on coherent weakly first countable spaces with a focal point'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, has-focal-point, compact, weakly-first-countable, frechet-urysohn, separable, finite-cantor-bendixson-rank, coherent, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.Alpha.UnderPsi.universal
---
## Statement

An implication between any two of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
holds in all spaces if and only if it holds in the following class.

Require a [focal point](../properties/has-focal-point.md),
[weak first countability](../properties/weakly-first-countable.md),
the [Fréchet–Urysohn property](../properties/frechet-urysohn.md),
[separability](../properties/separable.md),
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md),
[coherence](../properties/coherent.md) and a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

If the implication fails, take a [countable counterexample](alpha-countable-frechet-test.md)
and a point witnessing failure of the conclusion. The space must be
infinite since there is an infinite row. The
[simultaneous representation](alpha-weak-psi-model.md) gives a
[Ψ-space with two additional points](../families/focal-psi-spaces/index.md)
whose five global $\alpha$-properties agree with the local ones at this point.
It belongs to the class above and still witnesses failure. $\blacksquare$

## Remarks

These witnesses are [compact](has-focal-point-implies-compact.md).
They are also [scattered](finite-cantor-bendixson-rank-implies-scattered.md),
hence [$T_0$](scattered-implies-t0.md) and [sober](scattered-t0-implies-sober.md).
The [compact Hausdorff test](alpha-compact-psi-test.md) uses a different
extension of a Ψ-space.
